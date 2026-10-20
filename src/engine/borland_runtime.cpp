/*
 * HH16.EXE — Import Thunks, Sound Engine, Engine Init, Borland RTL
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments:
 *   11e0 (245 functions) — Windows API Import Address Table (IAT thunks)
 *   10e0 (54 functions)  — Sound engine core (qwave, waveOut, Mac SND)
 *   1110 (37 functions)  — Engine init, WndProc, DDE, error dialogs
 *   1138 (33 functions)  — Borland C++ 4.x RTL (EH, RTTI, atexit)
 *   1050 (19 functions)  — Prefs/INI helpers, channel slots
 *   1058 (15 functions)  — MAIN16.DLL interface stubs
 *   1048 (5 functions)   — Engine facade band (ctor/init/fini, cursors)
 *   10f8 (14 functions)  — Memory buffer roster
 *   1060 (4 functions)   — GPort save/restore band
 *   1028 (2 functions)   — AppEventMessage / idle-op band
 *   1070 (5 functions)   — Utility functions
 *   1078 (4 functions)   — Module helpers
 *   1108 (4 functions)   — Small helpers
 *   1130 (7 functions)   — Minor helpers
 *   1008 (5 functions)   — Device-record table band
 *
 * Raw Ghidra output: decomp/hh16_raw.c
 *
 * NAMING PASS 2026-10-19 (wave 64, lane C): every entry carries the
 * contract evidence line `// <Name> @ <seg>:<off> (FUN_<seg>_<off>)`.
 * Seg-1138 is rendered as Borland RTL census (`linked, not authored`)
 * per the wave-9 decode in recomp/PROGRESS.md. Names for the app bands
 * follow the 1:1 asm-verified Rust ports (recomp/crates/hwh-host/src/:
 * hh16_1110.rs, hh16_10e0.rs, hh16_10f8.rs, hh16_10f0.rs, hh16_tails.rs,
 * seg1048.rs, hh16_1128_10c0.rs) and the binary's own trace strings;
 * where the old census label was a Ghidra guess the law wins and the old
 * label is noted under the entry.
 */


// ========================================================================
// SEGMENT 11e0: Windows API Import Address Table (245 thunks)
// ========================================================================
//
// This segment is NOT engine code. It contains 245 far-jump stubs that
// dispatch to the actual Windows 3.1 API functions in GDI.EXE, USER.EXE,
// KERNEL.EXE, COMMDLG.DLL, MMSYSTEM.DLL, and TOOLHELP.DLL.
//
// Ghidra decompiles each as a tiny function, but they are all single
// JMP instructions. The thunk names ARE the descriptive API names.
//
// Breakdown by source DLL:
//
// --- COMMDLG.DLL (4 thunks, 11e0:0000-000c) ---
// GETOPENFILENAME     @ 11e0:0000  — File Open common dialog
// GETSAVEFILENAME     @ 11e0:0004  — File Save common dialog
// PRINTDLG            @ 11e0:0008  — Print common dialog
// COMMDLGEXTENDEDERROR @ 11e0:000c — Get common dialog error
//
// --- TOOLHELP.DLL (5 thunks, 11e0:0010-0024) ---
// Ordinal_2           @ 11e0:0010  — InterruptRegister (stack trace)
// Ordinal_3           @ 11e0:0014  — InterruptUnregister
// Ordinal_16          @ 11e0:0018  — StackTraceFirst
// Ordinal_21          @ 11e0:001c  — GlobalEntryHandle
// Ordinal_22          @ 11e0:0020  — GlobalEntryModule
// Ordinal_27          @ 11e0:0024  — TerminateApp
//
// --- GDI.EXE (72 thunks, 11e0:0028-0114) ---
// Drawing: SETBKCOLOR, SETBKMODE, SETSTRETCHBLTMODE, SETTEXTCOLOR,
//   INTERSECTCLIPRECT, ROUNDRECT, OFFSETCLIPRGN, TEXTOUT, BITBLT,
//   STRETCHBLT, ESCAPE, FILLRGN, FRAMERGN, SELECTCLIPRGN
// Objects: SELECTOBJECT, COMBINERGN, CREATEBITMAP, CREATECOMPATIBLEBITMAP,
//   CREATECOMPATIBLEDC, CREATEDC, CREATEFONTINDIRECT, CREATEPEN,
//   CREATEPOLYGONRGN, CREATERECTRGN, CREATERECTRGNINDIRECT, CREATESOLIDBRUSH,
//   DELETEDC, DELETEOBJECT, EQUALRGN, GETBITMAPBITS, GETCLIPBOX,
//   GETDEVICECAPS, GETOBJECT, GETSTOCKOBJECT, GETTEXTEXTENT, GETTEXTMETRICS,
//   OFFSETRGN, GETRGNBOX, UNREALIZEOBJECT, CREATEIC, PTINREGION,
//   RECTINREGION, CREATEPALETTE, SETSYSTEMPALETTEUSE, GETSYSTEMPALETTEUSE,
//   GETSYSTEMPALETTEENTRIES, STARTDOC, ENDDOC, STARTPAGE, ENDPAGE,
//   SETABORTPROC, STRETCHDIBITS, SETDIBITS, GETDIBITS, CREATEDIBITMAP,
//   SETDIBITSTODEVICE, GETVIEWPORTORGEX, GETWINDOWORGEX, SETVIEWPORTORGEX,
//   SETWINDOWORGEX, SELECTPALETTE, REALIZEPALETTE
//
// --- KERNEL.EXE (52 thunks, 11e0:0118-01e4) ---
// Memory: GLOBALALLOC, GLOBALREALLOC, GLOBALFREE, GLOBALLOCK, GLOBALUNLOCK,
//   GLOBALSIZE, GLOBALHANDLE, HMEMCPY, _HREAD, _HWRITE, GETFREESPACE
// Task/Module: WAITEVENT, GETCURRENTTASK, GETMODULEHANDLE, GETMODULEUSAGE,
//   GETMODULEFILENAME, GETPROCADDRESS, MAKEPROCINSTANCE, FREEPROCINSTANCE,
//   CATCH, THROW, LOADLIBRARY, FREELIBRARY
// Resources: FINDRESOURCE, LOADRESOURCE, LOCKRESOURCE, FREERESOURCE,
//   SIZEOFRESOURCE
// Files: OPENFILE, _LCLOSE, _LREAD, _LCREAT, _LLSEEK, _LOPEN, _LWRITE
// Strings: LSTRCPY, GETPROFILESTRING
// INI: GETPRIVATEPROFILEINT, GETPRIVATEPROFILESTRING, WRITEPRIVATEPROFILESTRING
// Misc: INITTASK, GETTEMPFILENAME, SETERRORMODE, __AHSHIFT, GETWINFLAGS,
//   FATALAPPEXIT, WINEXEC, SETHANDLECOUNT, DEBUGBREAK, ISBADWRITEPTR,
//   ISBADHUGEREADPTR, GLOBALADDATOM, GLOBALDELETEATOM, GLOBALGETATOMNAME
//
// --- MMSYSTEM.DLL (8 thunks, 11e0:01e4-0200) ---
// WAVEOUTOPEN, WAVEOUTCLOSE, WAVEOUTPREPAREHEADER, WAVEOUTUNPREPAREHEADER,
// WAVEOUTWRITE, WAVEOUTRESET, WAVEOUTGETPOSITION, TIMEGETTIME
//
// --- USER.EXE (104 thunks, 11e0:0204-03d0) ---
// Messages: MESSAGEBOX, GETMESSAGE, PEEKMESSAGE, POSTMESSAGE, SENDMESSAGE,
//   WAITMESSAGE, TRANSLATEMESSAGE, DISPATCHMESSAGE, POSTAPPMESSAGE,
//   REGISTERWINDOWMESSAGE, GETMESSAGEPOS, GETMESSAGETIME
// Windows: CREATEWINDOW, CREATEWINDOWEX, SHOWWINDOW, BRINGWINDOWTOTOP,
//   GETPARENT, ISWINDOW, FINDWINDOW, DESTROYWINDOW, MOVEWINDOW,
//   REGISTERCLASS, SETACTIVEWINDOW, GETACTIVEWINDOW, UPDATEWINDOW,
//   INVALIDATERECT, VALIDATERECT, GETWINDOWWORD, GETWINDOWLONG, SETWINDOWLONG,
//   SETWINDOWPOS, GETWINDOW, SETWINDOWPLACEMENT, GETDESKTOPWINDOW,
//   UNREGISTERCLASS
// Drawing: GETDC, RELEASEDC, BEGINPAINT, ENDPAINT, FILLRECT, INVERTRECT,
//   DRAWFOCUSRECT
// Menus: LOADMENU, CREATEMENU, DESTROYMENU, CHECKMENUITEM, ENABLEMENUITEM,
//   GETMENU, SETMENU, GETSUBMENU, DRAWMENUBAR, INSERTMENU, APPENDMENU
// Dialog: DIALOGBOX, ENDDIALOG, CREATEDIALOG, ISDIALOGMESSAGE, GETDLGITEM,
//   SETDLGITEMTEXT, GETDLGITEMTEXT
// Input: GETKEYSTATE, SETCAPTURE, RELEASECAPTURE, SETFOCUS, GETFOCUS,
//   GETCURSORPOS, SETCURSOR, SHOWCURSOR, GETASYNCKEYSTATE, GETKEYBOARDSTATE
// Scroll: SETSCROLLPOS, GETSCROLLPOS, SETSCROLLRANGE, GETSCROLLRANGE
// Rect: SETRECT, ISRECTEMPTY, INTERSECTRECT, SCROLLDC
// Clipboard: OPENCLIPBOARD, CLOSECLIPBOARD, EMPTYCLIPBOARD, GETCLIPBOARDOWNER,
//   SETCLIPBOARDDATA, GETCLIPBOARDDATA, ISCLIPBOARDFORMATAVAILABLE
// Misc: INITAPP, POSTQUITMESSAGE, SETTIMER, KILLTIMER, GETTICKCOUNT,
//   CLIENTTOSCREEN, SCREENTOCLIENT, GETWINDOWRECT, GETCLIENTRECT,
//   ENABLEWINDOW, ISWINDOWENABLED, GETWINDOWTEXT, SETWINDOWTEXT,
//   DEFWINDOWPROC, MESSAGEBEEP, GETSYSTEMMETRICS, SWAPMOUSEBUTTON,
//   ENUMTASKWINDOWS, GETMENUITEMCOUNT, SETMESSAGEQUEUE, LOADCURSOR,
//   LOADICON, LOADACCELERATORS, TRANSLATEACCELERATOR, _WSPRINTF
//
// --- Floating Point (1 thunk, 11e0:03d0) ---
// __FPMATH            @ 11e0:03d0  — Borland floating-point math emulation


// ========================================================================
// SEGMENT 1050: Prefs/INI Helpers & Channel Slots (19 functions)
// ========================================================================

// PrefsOpen @ 1050:129e (FUN_1050_129e)
//   Attempt to open the preferences/INI-backed file. Tries primary path
//   first, then falls back to alternate directory, then retries. Sets
//   output flag to 1 on success. Returns 0 on success, negative error
//   code on failure. (The old "ResourceOpen" label — the 10c0 config
//   system calls this as `prefs_open_1050_129e`, see
//   hh16_1128_10c0.rs.)

// StubSuccess @ 1050:1335 (FUN_1050_1335)
//   Empty stub that returns 0 (success). Used as placeholder callback.

// InvalidateRegion @ 1050:134c (FUN_1050_134c)
//   Invalidates a region on the window by delegating to
//   InvalidateRegion's target in seg 1118 (FUN_1118_01ad).

// AllocChannelSlot @ 1050:136f (FUN_1050_136f)
//   Scans 10 channel slots (base 0x5730, stride 0x101 bytes each).
//   Marks the first free slot as busy. Returns 0 on success with slot
//   index in *param_3, or 0xFFD6 if all 10 slots are occupied.

// PrefsClose @ 1050:13d9 (FUN_1050_13d9)
//   Closes the prefs handle (the 10c0 config layer calls this as
//   `prefs_close_1050_13d9`). (The old "FreeChannelSlot" label was
//   wrong — law: hh16_1128_10c0.rs trait.)

// GetChannelSlotPtr @ 1050:141b (FUN_1050_141b)
//   Returns far pointer to slot data (base 0x5730) if index is valid
//   and slot is in use. Returns 0 otherwise.

// SetDefaultAddress @ 1050:145c (FUN_1050_145c)
//   Sets a default memory address (0x613A) if param_2 is null.
//   Used to provide fallback storage for resource operations.

// ReadResourceHex @ 1050:1499 (FUN_1050_1499)
//   Reads a hex-encoded string from an INI file via GetPrivateProfileString,
//   then converts the hex pairs (0-9, A-F, a-f) to raw bytes. Writes
//   output to param_7, byte count to *param_9. String refs:
//   "AdjustColorTable", "UseResFile_emulation_passed_refN"

// GetProfileStringFromResource @ 1050:1696 (FUN_1050_1696)
//   Wrapper for GetPrivateProfileString using a resource file handle.
//   Returns 0 on success, 0xFF3F if no handle, 0xFF40 if no string found.

// PrefsWrite @ 1050:179c (FUN_1050_179c)
//   Prefs write through the open handle (the 10c0 config layer calls
//   this as `prefs_write_1050_179c` with (h, p1..p5, far p6, p7, p8)).
//   (The old "UseResFileReadHex stack-frame shim" label contradicted the
//   call shape — law wins.)

// PrefsWriteSection @ 1050:18ec (FUN_1050_18ec)
//   Prefs section write with a named section (the 10c0 config layer
//   calls this as `prefs_write_section_1050_18ec`). (The old
//   "GetProfileStringNoSection" label was wrong — law wins.)

// FatalReport @ 1050:19ba (FUN_1050_19ba)
//   Fatal report: (handle, title far, msg far) — the engine's fatal
//   error sink. (The old "NoOp (breakpoint target)" label was wrong —
//   the 10c0 layer calls it as `fatal_1050_19ba` at asm 090d-0916.)

// SpriteTextBufferInit @ 1050:19cf (FUN_1050_19cf)
//   Allocates a 500-byte buffer via the sprite alloc (FUN_10a8_03dd) and
//   stores the far pointer at global 0x62CA. Calls the zero-fill
//   (FUN_10a8_0740) on the buffer. (Rust: `init_1050_19cf`.)

// FreeSpriteTextBuffer @ 1050:1a11 (FUN_1050_1a11)
//   Frees the sprite text buffer at 0x62CA using the free (FUN_1120_0ddd),
//   then zeros the global pointer.

// WarnStub @ 1050:1ac5 (FUN_1050_1ac5)
//   Empty stub — the warn/error sink hook (rust: `warn_1050_1ac5` /
//   `error_1050_1ac5`).

// ScriptAssert @ 1050:1ada (FUN_1050_1ada)
//   Script assertion: if param_1 is 0 (indicating no active script),
//   displays the error message "attempt to use script %s having no play
//   function" via the error dialog (FUN_10a8_0e38). Returns param_1.
//   (Rust: `assert_1050_1ada_w` / `assert_1050_1ada_d`.)

// RegionCollect @ 1050:1b2c (FUN_1050_1b2c)
//   Complex merge-join of two sorted arrays with callback comparison.
//   Uses 0x7FFF as sentinel value (end-of-list). Walks two input lists,
//   merges equal values, invokes param_2 callback for each match.
//   Returns 1 if callback returned non-zero, 0 otherwise. (Rust:
//   `region_collect_1050_1b2c`; the old "MergeSortedLists" label kept as
//   the role description.)

// CompareValues @ 1050:1d9c (FUN_1050_1d9c)
//   Compares two int values. Returns (value << 8) | 1 if equal,
//   or just (value << 8) if different.

// GetSpriteDataById @ 1050:1dc7 (FUN_1050_1dc7)
//   Calls the sprite lookup (FUN_10a8_0185) with param_1/param_2, stores
//   result in *param_3. Returns true if result is non-zero.


// ========================================================================
// SEGMENT 1058: MAIN16.DLL / UNMAIN16.DLL Interface Stubs (15 functions)
// ========================================================================
//
// These functions dispatch through a vtable stored at global address 0x6350.
// The vtable is populated when MAIN16.DLL is loaded. Each function indexes
// into this table at a specific offset:
//   Offset 0x04: dispatch1 (used by FUN_1058_00aa)
//   Offset 0x08: dispatch2 (used by FUN_1058_00e8)
//   Offset 0x0C: dispatch3 (used by FUN_1058_0134)
//   Offset 0x10: dispatch5 (used by FUN_1058_01a0)
//   Offset 0x14: dispatch6 (used by FUN_1058_01d0)
//   Offset 0x1C: dispatch4 (used by FUN_1058_016e)
//
// All calls pass the module handle (0x6350) as the first two words
// (segment:offset) plus any additional parameters.

// ModuleCheckDirty @ 1058:0000 (FUN_1058_0000)
//   Checks if the dirty flag at 0x1314 is set. If so, clears it and
//   calls the invalidate (FUN_1080_00f6), then sets flag at
//   s_ScanRgnRects+0x0F.

// ModuleClearDirty @ 1058:002b (FUN_1058_002b)
//   Clears dirty flags on "ScanRgnRects" state (offsets 0x0E and 0x0F).
//   Calls FUN_1080_0127 first.

// ModuleInvalidate @ 1058:0056 (FUN_1058_0056)
//   Delegates to FUN_1088_00f0 (invalidate with 4 params).

// ModuleDispatch1 @ 1058:00aa (FUN_1058_00aa)
//   Dispatches through vtable offset 0x04 if no dirty flags are set.
//   Called when the engine needs to invoke a DLL function. (Called from
//   WndProc with a pt dword — rust `call_1058_00aa`.)

// ModuleDispatch2 @ 1058:00e8 (FUN_1058_00e8)
//   Dispatches through vtable offset 0x08 if no dirty flags, then
//   calls ModuleCheckDirty (FUN_1058_0000) to flush pending changes.

// ModuleDispatch3 @ 1058:0134 (FUN_1058_0134)
//   Dispatches through vtable offset 0x0C with param_1/param_2/param_3,
//   then calls ModuleCheckDirty.

// ModuleDispatch4 @ 1058:016e (FUN_1058_016e)
//   Dispatches through vtable offset 0x1C with param_1/param_2.

// ModuleDispatch5 @ 1058:01a0 (FUN_1058_01a0)
//   Dispatches through vtable offset 0x10 with param_1.

// ModuleDispatch6 @ 1058:01d0 (FUN_1058_01d0)
//   Dispatches through vtable offset 0x14 with no extra params.

// ModuleTick @ 1058:01fc (FUN_1058_01fc)
//   The DLL service tick: flushes dirty state, then dispatches through
//   different vtables depending on flag at s_ScanRgnRects+0x0F:
//   - If 0: dispatches through 0x6350 vtable
//   - If 1: dispatches through 0x62D6 vtable
//   Returns the result of the dispatch. (Old label "ModuleGetSomething";
//   the ShellRun loop and the rust host trait both call it as the tick:
//   `tick_1058_01fc`.)


// ========================================================================
// SEGMENT 10e0: Sound Engine Core — qwave (54 functions)
// ========================================================================
//
// The qwave (Quick Wave) sound engine manages waveform audio playback
// through the Win16 multimedia API. Key data structures in DGROUP:
//
//   0x2024 (2 bytes)  — waveOut device handle (segment)
//   0x2026 (2 bytes)  — last sound error code
//   0x2028 (2 bytes)  — currently playing sound ID
//   0x2032-2034 (4 bytes) — current wave buffer far pointer
//   0x2036 (2 bytes)  — current buffer rotation index
//   0x2038 (4 bytes)  — active sound block count
//   0x203A (2 bytes)  — number of queued wave blocks
//   0x203C-203E (4 bytes) — spool buffer for large sounds
//   0x2040 (4 bytes)  — last tick timestamp (for timed processing)
//   0x2044 (1 byte)   — re-entrancy guard flag
//   0x2046 (2 bytes)  — in-callback depth counter
//   0x2048 (2 bytes)  — current channel being processed
//   0x7592-7594 (20 bytes) — per-channel sound linked list heads (5 channels)
//   0x75A6 (10 bytes) — per-channel sound count
//   0x75B0 (60 bytes) — per-channel per-voice callback ptrs (6 voices × 5 ch)
//   0x75EC-75EE (80 bytes) — per-channel per-voice callback addrs
//   0x7582 (2 bytes)  — last completed buffer index
//   0x7584-7586 (4 bytes) — current wave buffer pointer (active)
//   0x7588-758A (4 bytes) — current wave data size
//   0x758C (2 bytes)  — current output channel index
//   0x758E (2 bytes)  — pending callback count
//   0x7624 (6 bytes)  — wave buffer status flags: 'D'(one) or 'P'(laying)
//   0x7664+ (6×32 bytes) — WAVEHDR structures (6 buffers)
//   0x7724 (6 bytes)  — buffer state array ('D' or 'P')
//   0x772C-772E (24 bytes) — per-buffer far pointers (6 buffers)
//   0x7744-774A (240 bytes) — callback table (30 entries × 8 bytes: ptr, ptr, channel, flag)
//   0x7834 (4096 bytes) — channel bitmask array (2048 × 2 bytes)

// --- Sound Init / Shutdown ---

// SoundInit @ 10e0:08ae (FUN_10e0_08ae)
//   Full sound engine initialization. Clears channel bitmask array,
//   registers "qwave_Next_Message" window message, zeros per-channel
//   data, sets buffer states to 'D'(one), calls ClearSoundChannels,
//   then opens wave output device via OpenWaveDevice (FUN_10e0_237f)
//   (22kHz, 16-bit, mono). Returns the registered message ID on
//   success, 0 on failure. (Rust: `sound_10e0_08ae`.)

// SoundShutdown @ 10e0:0938 (FUN_10e0_0938)
//   Full sound engine shutdown. Clears channels, closes wave device,
//   frees spool buffer at 0x203C, frees all 6 wave buffers.

// ClearChannelBitmask @ 10e0:002a (FUN_10e0_002a)
//   Zeros the 2048-entry channel bitmask array at 0x7834.

// ClearSoundChannels @ 10e0:05d6 (FUN_10e0_05d6)
//   Zeros per-channel structures. If param_1==0, clears all 4 channels.
//   Otherwise clears only the specified channel (1-4). Also clears
//   the 30-entry callback table for matching channels.

// --- Wave Device Management ---

// OpenWaveDevice @ 10e0:237f (FUN_10e0_237f)
//   Opens the wave output device with waveOutOpen. Params: sample rate,
//   bits per sample, channels. Sets up the device handle at 0x2024.

// CloseWaveDevice @ 10e0:0814 (FUN_10e0_0814)
//   Closes the wave output device. Resets device, unprepares all 'P'
//   (playing) headers, then calls waveOutClose. Zeros handle and counters.

// PrepareWaveHeader @ 10e0:24d4 (FUN_10e0_24d4)
//   Prepares a wave header via waveOutPrepareHeader for submission
//   to the wave device.

// SubmitWaveBuffers @ 10e0:22dd (FUN_10e0_22dd)
//   Writes prepared wave headers to the wave output device via waveOutWrite.

// UnprepareWaveHeader @ 10e0:02bd (FUN_10e0_02bd)
//   Wrapper for waveOutUnprepareHeader. Decrements active block count
//   at 0x201C and advances buffer position.

// --- Sound Playback Pipeline ---

// QwaveServiceLoop @ 10e0:09be (FUN_10e0_09be)
//   Main sound service routine. If fewer than 4 blocks are queued,
//   gets the next sound to play, prepares the header, and submits.
//   Loops until 4 blocks are queued or no more sounds pending.
//   Calls ServiceFlaggedSounds at the end.

// SoundMessagePump @ 10e0:0a76 (FUN_10e0_0a76)
//   Runs a PeekMessage/TranslateMessage/DispatchMessage loop to
//   process sound-related Windows messages. Two modes: if sound
//   playing (0x2022), just pump; otherwise also process "qwave Next Message".

// SoundTick @ 10e0:0bd2 (FUN_10e0_0bd2)
//   Main sound processing tick called from timer. If not re-entering,
//   runs the message pump, processes completed buffers, and invokes
//   pending callbacks from the 30-entry callback table at 0x7744.

// TimedSoundTick @ 10e0:0cc1 (FUN_10e0_0cc1)
//   Throttled version of SoundTick — only processes if 100ms has
//   elapsed since the last tick (timestamp at 0x2040).

// RotatePreparedBuffers @ 10e0:0b43 (FUN_10e0_0b43)
//   Scans buffer state array looking for 'P'(laying) buffers with
//   the WHDR_DONE bit set. Calls CompleteSoundBuffer for each.

// DoubleRotateBuffers @ 10e0:0bb5 (FUN_10e0_0bb5)
//   Calls RotatePreparedBuffers twice to ensure all completed buffers
//   are processed.

// CompleteSoundBuffer @ 10e0:0ec3 (FUN_10e0_0ec3)
//   Handles completion of a wave buffer. Registers per-voice callbacks,
//   unprepares the wave header, marks slot 'D'(one), decrements active
//   block count. Calls QwaveServiceLoop to keep the pipeline full.

// QwaveMMDone @ 10e0:0f9b (FUN_10e0_0f9b)
//   waveOut callback for block completion. Validates buffer pointer
//   with IsBadWritePtr, walks the sound chain marking blocks as done,
//   then unprepares the header. (Binary string: "qwaveMMDone".)

// QwaveMMCloseLog @ 10e0:1157 (FUN_10e0_1157)
//   Logs "qwaveMMClose" debug message, returns 1.

// QwaveMMOpenLog @ 10e0:0e8c (FUN_10e0_0e8c)
//   Logs "qwaveMMOpen" debug message, returns 1.

// --- Sound Resource Loading ---

// FindSoundResource @ 10e0:039d (FUN_10e0_039d)
//   Finds a sound resource by fourcc code 'snd ' (0x20646E73) and
//   resource ID via FUN_1018_14D8.

// GetSoundBlock @ 10e0:0468 (FUN_10e0_0468)
//   Finds a sound resource and validates its type (must be 1 or 2).
//   Returns the sound block pointer, or NULL if invalid.

// CreateSoundObject @ 10e0:04c6 (FUN_10e0_04c6)
//   Allocates a new sound scene object. Creates a sprite buffer (0x54
//   bytes), initializes type and flags, attaches to scene lifecycle.
//   If sound type is not 1 or 2, frees the buffer and returns NULL.

// ParseSoundFormat @ 10e0:12f2 (FUN_10e0_12f2)
//   Parses a sound resource header. Supports type 1 (Mac SND format)
//   and type 2 (Windows WAV format). Fills in the WAVEFORMATEX-like
//   structure at param_2: sample rate, bit depth, buffer size, data offset.
//   String ref: "zz_sps_%d_stereo_%d_size_"

// LoadAndParseSound @ 10e0:14ff (FUN_10e0_14ff)
//   Large function (~200 lines). Allocates sound buffer, loads resource
//   data, parses the format. If data > 0x20000 bytes, enables spooling
//   mode (flag 0x20). Calls ParseSoundFormat and sets up playback.

// LoadSoundWrapper @ 10e0:16c4 (FUN_10e0_16c4)
//   Loads a sound resource then parses its format. Frees buffer on failure.

// MixAudioSamples @ 10e0:123d (FUN_10e0_123d)
//   Mixes two audio sample buffers by adding corresponding 16-bit samples.
//   Clamps results to [-32768, 32767] (saturating addition).

// --- Sound Channel Management ---

// FindFreeChannel @ 10e0:11db (FUN_10e0_11db)
//   Finds the first unused channel slot (channels 1-4). Returns channel
//   index (1-4), or 0 if all are occupied.

// StopSoundById @ 10e0:0053 (FUN_10e0_0053)
//   Stops a sound by finding its resource and calling character stop.

// StopSoundChannel @ 10e0:03d3 (FUN_10e0_03d3)
//   Pauses character animation, finds the sound resource, then resumes.

// ProcessPendingSounds @ 10e0:0107 (FUN_10e0_0107)
//   Iterates all 2048 channel bitmask entries. For each set bit, checks
//   if the sound is still playing (via FindSoundBySpriteId
//   FUN_10e0_17f4). If not, stops it.

// FindSoundByOffset2 @ 10e0:172c (FUN_10e0_172c)
//   Searches all 4 channels' linked lists for a sound whose data[2]
//   field matches param_1.

// FindSoundByOffset3 @ 10e0:1790 (FUN_10e0_1790)
//   Searches all 4 channels' linked lists for a sound whose data[3]
//   field matches param_1.

// FindSoundBySpriteId @ 10e0:17f4 (FUN_10e0_17f4)
//   Searches all 4 channels' linked lists for a sound whose sprite ID
//   (at offset +0x32) matches param_1.

// ReleaseSoundObject @ 10e0:1859 (FUN_10e0_1859)
//   Releases a sound scene object. If not spooling (flag 0x20 clear),
//   frees the sound data block. If spooling, frees the resource handle.
//   Checks bitmask to avoid double-free. Calls scene free
//   (FUN_1120_0833).

// ServiceFlaggedSounds @ 10e0:19aa (FUN_10e0_19aa)
//   Walks all 4 channels. For each sound with the service flag (0x10)
//   set in its status byte, removes it from the list and calls
//   ReleaseSoundObject.

// MarkChannelServiceNeeded @ 10e0:0d68 (FUN_10e0_0d68)
//   Walks a channel's linked list and sets the service flag (0x10)
//   on every sound object.

// MarkAllChannelsService @ 10e0:0db1 (FUN_10e0_0db1)
//   If param_1==0, marks all 4 channels for service. Otherwise marks
//   only the specified channel. Then calls ServiceFlaggedSounds.

// RegisterSoundCallback @ 10e0:077e (FUN_10e0_077e)
//   Adds a callback entry to the 30-slot table at 0x7744. Each entry
//   is {far_ptr, channel, flag}. Error: "MAXCALLBACKS_Exceeded".

// --- Buffer Rotation ---

// AllocateWaveBuffers @ 10e0:1a6a (FUN_10e0_1a6a)
//   Allocates 6 wave output buffers (0x4000 bytes each) if not already
//   allocated. Stores far pointers at 0x772C-0x772E.

// PrepareNextBuffer @ 10e0:1aaf (FUN_10e0_1aaf)
//   Sets up the next buffer in rotation. Selects the next buffer from
//   the 6-slot pool (based on current index at 0x758C), clears channel
//   state, and prepares the wave header.

// RotatePrepBuffers @ 10e0:1b30 (FUN_10e0_1b30)
//   Advances to the next buffer in the rotation (circular, max 5).
//   Sets buffer state to 'P'(laying), stores data size at 0x7588.

// InitBufferRotation @ 10e0:1bb4 (FUN_10e0_1bb4)
//   Prepares the first buffer, fills it with silence (0x800 = PCM center),
//   then calls RotatePrepBuffers to start the rotation.

// ReadSoundData @ 10e0:1bf9 (FUN_10e0_1bf9)
//   Reads bytes from a sound resource into the current buffer. For
//   spooling sounds (flag 0x20), reads from scene resource. For normal
//   sounds, calculates offset from base pointer. Handles 8-bit sample
//   expansion if bit depth is 8.

// FillWaveBuffer @ 10e0:1ce8 (FUN_10e0_1ce8)
//   Large function (~180 lines). Fills a wave buffer with sound data.
//   Handles format conversion (8-bit unsigned to 16-bit signed), mono
//   to stereo duplication, and sample interpolation. Advances read
//   position and detects end-of-data for buffer rotation callbacks.

// PlaySoundData @ 10e0:2108 (FUN_10e0_2108)
//   Main sound playback entry point. Allocates a mixing buffer, calls
//   FillWaveBuffer for 4 buffers in sequence, validates data pointers
//   with IsBadHugeReadPtr, handles sample mixing and copying, then
//   calls RotatePrepBuffers to submit.

// GetNextSoundToPlay @ 10e0:22f6 (FUN_10e0_22f6)
//   Dequeues the next pending sound from the channel's linked list.

// --- Mac SND Conversion ---

// qwaveAddMacSND @ 10e0:2692 (FUN_10e0_2692)
//   Converts a Mac SND resource to Windows WAV format. Reads the Mac
//   sound header, extracts sample data, and reformats for waveOut.
//   String ref: "qwaveAddMacSND" (binary's own trace string — name kept
//   verbatim).

// GetMacSNDInfo @ 10e0:2781 (FUN_10e0_2781)
//   Reads Mac SND resource header to extract format information
//   (sample rate, sample count, sound type).

// CreateEmptyWave @ 10e0:27cb (FUN_10e0_27cb)
//   Creates a silent wave buffer with specified parameters.
//   String ref: "CreateEmptyWave".

// freeWaveSND @ 10e0:27fc (FUN_10e0_27fc)
//   Frees a previously allocated sound wave resource.
//   String ref: "freeWaveSND".

// --- qwave API ---

// qwaveAddCallback @ 10e0:2b6d (FUN_10e0_2b6d)
//   Registers a callback to be invoked when a sound finishes playing.
//   String ref: "qwaveAddCallback".

// qwaveStop @ 10e0:2bdf (FUN_10e0_2bdf)
//   Stops a sound on a specific channel. Sends "qwaveStop" message.
//   String ref: "qwaveStop".

// QwavePlay @ 10e0:2c76 (FUN_10e0_2c76)
//   Starts playing a sound on a channel. Main entry point for game code
//   to trigger sound effects and speech.


// ========================================================================
// SEGMENT 1110: Engine Initialization, WndProc & Error Dialogs (37 functions)
// ========================================================================

// --- Error Dialogs ---

// ShowErrorDialog @ 1110:0000 (FUN_1110_0000)
//   Displays a MessageBox with up to 5 string parameters. Calls strcat
//   (FUN_1000_14b6) on each non-null string, then MESSAGEBOX.
//   Used throughout the engine for all user-facing error messages.

// --- Engine Initialization ---

// WinMain @ 1110:05be (FUN_1110_05be)
//   THE MAIN ENGINE STARTUP (~270 lines). This IS WinMain — the wave-9
//   ledger law names FUN_1110_05be as WinMain (the old "EngineInitialize,
//   called from WinMain" label contradicted the law; the Entry stub at
//   1000:0000 calls 05be directly).
//   Steps:
//     1. GetModulePath (FUN_1110_052f) — Get module path
//     2. FindExistingWindow (FUN_1110_04e9) — Check for existing
//        instance (singleton)
//     3. SETMESSAGEQUEUE — Start at 64, retry down to 8
//     4. SETHANDLECOUNT(0x28) — Set file handle count to 40
//     5. strcpy (FUN_1000_156c) — build the DLL paths, then load DLLs
//     6. signal (FUN_1000_4b6f) — Install FPE signal handler
//     7. LOADACCELERATORS — Load "MenuBarAccel"
//     8. FUN_10a8_0080 — Init sprite manager (alloc 0x100)
//     9. FUN_10c0_0afc — Get engine configuration
//    10. CheckDisplayMode (FUN_1110_0362) — must be 256-color
//    11. CheckMemory (FUN_1110_041b) — Check minimum memory
//    12. FUN_10a8_014E — Init engine window
//    13. FUN_1120_0000 — Init timer system
//    14. FUN_10a0_14EC — Init scene manager (-1 = CD check failed)
//    15. SoundInit (FUN_10e0_08ae) — Init sound engine
//    16. FUN_1128_07BE — Init event queue
//    17. FUN_10c0_0F32 — Init config system
//    18. EngineShutdown (FUN_1110_0789) — cleanup on success
//   Error messages:
//     "Unable_to_allocate_message_queue"
//     "Unable_to_install_FPE_signal"
//     "Can_only_run_with_a_256_color_display"
//     "Can_only_run_with_a_256_color_screen_size"
//     "This_application_could_not_find_the_engine_DLL"
//     "System_resources_have_been_used_up"
//     "Please_make_sure_that_the_CD_is..."
//     "Requires_16_bit_sound"

// EngineShutdown @ 1110:0789 (FUN_1110_0789)
//   Full engine cleanup sequence (reverse of init):
//     1. SceneCompositionDone (FUN_1110_139c) — scene composition done
//     2. MarkAllChannelsService (FUN_10e0_0db1) — mark sound channels
//     3. SoundShutdown (FUN_10e0_0938) — Sound engine shutdown
//     4. FUN_10a0_1CE1 — Scene manager shutdown
//     5. FUN_1018_177A — Scene query shutdown
//     6. StubReturn (FUN_1110_0774) — Stub (placeholder)
//     7. Memory allocation checks ("Allocation_before/after_CleanUpMemoryMap")
//     8. FUN_1120_012F — Timer system shutdown
//     9. StubReturn (FUN_1110_0774) — Stub (placeholder)

// EngineQuit @ 1110:07ed (FUN_1110_07ed)
//   Calls EngineShutdown then FATALAPPEXIT with "Quitting".

// --- Display / Memory Checks ---

// CheckDisplayMode @ 1110:0362 (FUN_1110_0362)
//   Verifies the display is in 256-color mode. Gets DC, checks
//   GETDEVICECAPS(BITSPIXEL) == 8 and GETDEVICECAPS(PLANES) == 1.
//   Error: "Can_only_run_with_a_256_color_display/screen_size".

// CheckMemory @ 1110:041b (FUN_1110_041b)
//   Verifies minimum free memory. Reads "Min_Memory" from INI,
//   compares against GETFREESPACE. Error: "Can_only_run_with_X_or_more_bytes".

// FindExistingWindow @ 1110:04e9 (FUN_1110_04e9)
//   Uses FINDWINDOW("Mac_Window") to check if another instance is
//   running. If found, brings it to front and returns true.

// GetModulePath @ 1110:052f (FUN_1110_052f)
//   Gets the module's file path via GETMODULEFILENAME, strips the
//   filename to get the directory path. Sets up for DLL loading.

// --- DDE (Dynamic Data Exchange) ---

// DdeCallback @ 1110:013f (FUN_1110_013f)
//   DDEML callback function. Handles DDE messages:
//     - 0x8002 (XTYP_DISCONNECT): returns 0
//     - 0x1062 (XTYP_WILDCONNECT): validates service/topic match
//     - 0x4050 (XTYP_REQUEST): processes data request, creates response
//     - 0x80C2 (XTYP_ADVISE): returns 0
//   (Rust: `dde_callback_013f`.)

// DdeInitialize @ 1110:0265 (FUN_1110_0265)
//   Initializes DDE conversation. Creates string handles for "System"
//   and app topic, registers the DDE callback. Uses TOOLHELP functions
//   Ordinal_2 (InterruptRegister), Ordinal_21/22 (GlobalEntryHandle/Module),
//   Ordinal_27 (TerminateApp).

// DdeShutdown @ 1110:02fe (FUN_1110_02fe)
//   Closes DDE conversation. Frees string handles, calls Ordinal_3
//   (InterruptUnregister) and Ordinal_22 (GlobalEntryModule).

// --- Window Management ---

// CreateEngineWindow @ 1110:00d7 (FUN_1110_00d7)
//   Creates the main engine window. Registers window class, creates the
//   window with "Too_many_rects_in_one_time_slice" as title placeholder,
//   sets up dirty rect tracking (max 100 rects), and stores window handle.
//   Calls FUN_1080_00C0 to complete setup.

// WndProc @ 1110:0c19 (FUN_1110_0c19)
//   THE MAIN WINDOW PROCEDURE (~700+ lines). Dispatches Windows messages:
//     WM_CREATE, WM_DESTROY, WM_PAINT, WM_TIMER, WM_SIZE, WM_ACTIVATE,
//     WM_LBUTTONDOWN, WM_LBUTTONUP, WM_RBUTTONDOWN, WM_RBUTTONUP,
//     WM_MOUSEMOVE, WM_KEYDOWN, WM_SYSKEYDOWN, WM_COMMAND, WM_HSCROLL,
//     WM_VSCROLL, WM_DISPLAYCHANGE, WM_INITMENUPOPUP, WM_MENUSELECT,
//     and the registered "qwave Next Message".
//   (Rust: `wndproc_0c19`.)

// SceneCompositionDone @ 1110:139c (FUN_1110_139c)
//   Finalizes scene composition. Called during engine shutdown.

// SetEngineWindow @ 1110:1400 (FUN_1110_1400)
//   Sets the engine's main window handle (stored at 0x8A4C).

// GetEngineWindow @ 1110:143b (FUN_1110_143b)
//   Returns the engine's main window handle from 0x8A4C.

// GetEngineDC @ 1110:145a (FUN_1110_145a)
//   Gets a device context for the engine window via GETDC.

// ReleaseEngineDC @ 1110:1479 (FUN_1110_1479)
//   Releases a device context for the engine window via RELEASEDC.

// --- Message Dispatch ---

// TranslateAndDispatch @ 1110:08e3 (FUN_1110_08e3)
//   Main message dispatcher. If dialog active, uses ISDIALOGMESSAGE.
//   Otherwise checks the AppEventMessage filter (FUN_1028_00b9), then
//   special key 0x12 (Alt), tries accelerator translation via
//   TranslateAccelerator (FUN_1110_088a), then falls through to
//   TRANSLATEMESSAGE/DISPATCHMESSAGE.

// TranslateAccelerator @ 1110:088a (FUN_1110_088a)
//   Attempts to translate an accelerator key using the loaded accelerator
//   table at 0x8B4C. Returns 1 if translated (message consumed).

// ShellRun @ 1110:0974 (FUN_1110_0974)
//   THE MAIN EVENT LOOP (~170 lines; rust host trait:
//   `shell_run_1110_0974` — the old "MainEventLoop" label kept as the
//   role description). Runs until quit flag at 0x341E:
//     1. Get high-speed timer tick
//     2. Process callbacks via FUN_1038_00D0
//     3. Release engine DC via ReleaseEngineDC (FUN_1110_1479)
//     4. Update engine window via UpdateEngineWindow (FUN_1110_0816)
//     5. Check display change via HandleDisplayChange (FUN_1110_18e5)
//     6. Inner loop: PEEKMESSAGE → TranslateAndDispatch
//     7. Process DLL events via ModuleTick (FUN_1058_01fc)
//     8. Sprite tick via FUN_10a8_10C5
//     9. Process callbacks via FUN_1038_0105
//    10. Exit when 0x341E flag set

// --- Window Handlers ---

// SetQuitFlag @ 1110:0af2 (FUN_1110_0af2)
//   Sets the quit flag at 0x341E to 1, causing ShellRun to exit.

// HandleWindowClose @ 1110:0b0c (FUN_1110_0b0c)
//   Gets the front window via FUN_1128_0F40, calls close handlers.

// HandleWindowCommand @ 1110:0b79 (FUN_1110_0b79)
//   Processes a WM_COMMAND from window controls. Gets the DLL module
//   vtable from 0x6350 and dispatches.

// HandleDialogDispatch @ 1110:0be0 (FUN_1110_0be0)
//   Releases DC, then dispatches to FUN_1090_003A for dialog processing.

// UpdateEngineWindow @ 1110:0816 (FUN_1110_0816)
//   Gets scene rect, calls FUN_1120_103C (timer update) and
//   FUN_1088_148B (refresh), then invalidates via ModuleInvalidate
//   (FUN_1058_0056).

// HandleTimerTick @ 1110:1607 (FUN_1110_1607)
//   Processes WM_TIMER messages. Calls timer manager.

// HandleRepaint @ 1110:16c4 (FUN_1110_16c4)
//   Processes WM_PAINT messages. Calls the render pipeline.

// HandleSizeChange @ 1110:1850 (FUN_1110_1850)
//   Processes WM_SIZE messages. Updates engine dimensions.

// HandleActivate @ 1110:187d (FUN_1110_187d)
//   Processes WM_ACTIVATE messages. Updates engine active state.

// HandleDisplayChange @ 1110:18e5 (FUN_1110_18e5)
//   Processes WM_DISPLAYCHANGE. Checks if display mode changed.

// HandleKeyDown @ 1110:19ca (FUN_1110_19ca)
//   Processes WM_KEYDOWN. Forwards to script/input handler.

// HandleSysKeyDown @ 1110:1a7d (FUN_1110_1a7d)
//   Processes WM_SYSKEYDOWN. Handles Alt+key combinations.

// HandleMouseDown @ 1110:1bc3 (FUN_1110_1bc3)
//   Processes WM_LBUTTONDOWN/WM_RBUTTONDOWN. Hit-tests scene objects.

// HandleMouseUp @ 1110:1c0d (FUN_1110_1c0d)
//   Processes WM_LBUTTONUP/WM_RBUTTONUP. Completes click interaction.

// HandleMouseMove @ 1110:1c5c (FUN_1110_1c5c)
//   Processes WM_MOUSEMOVE. Updates cursor and hover state.

// StubReturn @ 1110:0774 (FUN_1110_0774)
//   Empty function used as placeholder in the init/shutdown sequence.


// ========================================================================
// SEGMENT 1138: Borland C++ 4.x RTL — Exception Handling / RTTI
// (33 functions; linked, not authored)
// ========================================================================
//
// This segment contains the Borland C++ 4.x runtime exception-handling
// and RTTI support linked into HH16.EXE. It provides:
//   - C++ exception handling (throw, catch, unwind, rethrow)
//   - RTTI (Run-Time Type Information) support
//   - Class hierarchy type comparison
//   - Virtual dispatch helpers
//   - atexit / static-init guard support
//   - Local object destruction (scope exit)
//
// Per the wave-9 decode (recomp/PROGRESS.md): the registry init
// (FUN_1138_0363) has exactly 2 callers (Entry FUN_1000_0000 + duplicate
// FUN_1000_000c), both pre-INITTASK; no engine surface. The native recomp
// relies on Rust's native EH instead; these bodies are census-only.
//
// Key data structures:
//   0x10-0x14 — Exception registration chain head
//   DAT_1150_3FE0-3FE2 — EhState (exception handling state)
//   DAT_1150_4108-410A — typeinfo table root far (wave-9 law; the old
//     "RTL heap info" gloss was wrong. The rust DGROUP map models this
//     pair as the "rope root far")
//   DAT_1150_4126-412A — RTL work slots (the rust DGROUP map calls these
//     the "rope work slots"; old "RTL task data" gloss unverified)

// Borland RTL — EhFrameRegister @ 1138:0000 (FUN_1138_0000); linked, not
//   authored
//   Registers an exception handling frame on the chain at 0x14.
//   Stores BX, AX, stack pointer, priority table pointer, and two
//   string references ("PlayMoviSndBufferWin" sentinel, "Too_many_rects"
//   sentinel). This is the __CxxRegisterExceptionObject preamble.

// Borland RTL — TypeDescFetch @ 1138:030b (FUN_1138_030b); linked, not
//   authored
//   Given an object pointer and offset, walks the vtable to find the
//   type descriptor at offset 0x1A of the base class info.

// Borland RTL — EhRegistryInit @ 1138:0363 (FUN_1138_0363); linked, not
//   authored
//   BC++ exception/typeinfo registry init (FEED-magic records; typeinfo
//   table DAT_1150_4108/410a). WAVE-9 LAW: this is NOT RTL startup —
//   the old "RTLInit" label was wrong. Exactly 2 callers (Entry
//   FUN_1000_0000 @61 + duplicate FUN_1000_000c @140), both pre-INITTASK;
//   no engine surface.

// Borland RTL — TypeinfoCompare @ 1138:09c7 (FUN_1138_09c7); linked, not
//   authored
//   Compares two far type-info descriptors. Checks segment match first,
//   then compares contents via vtable offset + name pointer. Returns
//   1 if equal, 0 if different.

// Borland RTL — BaseClassSearch @ 1138:0a64 (FUN_1138_0a64); linked, not
//   authored
//   Recursively searches a class hierarchy for a matching base class
//   type descriptor. Walks the base class array, checks each entry
//   and its children (if flag bit 2 set). Used for dynamic_cast and
//   catch matching.

// Borland RTL — HierarchyIsa @ 1138:0bb5 (FUN_1138_0bb5); linked, not
//   authored
//   Compares two class hierarchy entries for is-a relationship.
//   Checks CV qualifiers (bits 0x10, 0x400, 0x3000), walks up the
//   inheritance chain (following offsets +6/+8) to find a match.
//   Returns 1 if param_1 is-a param_3.

// Borland RTL — CatchTypeMatch @ 1138:0dfe (FUN_1138_0dfe); linked, not
//   authored
//   Determines if a thrown exception matches a catch clause type.
//   Uses HierarchyIsa for direct match, then checks base
//   classes (following offset +6/+8 for indirect match).

// Borland RTL — DispatchDestructor @ 1138:0efd (FUN_1138_0efd); linked,
//   not authored
//   Dispatches a destructor or handler call based on parameter flags.
//   The param_6 bits encode calling convention and parameter types:
//     bit 0: this pointer vs no this
//     bit 2: hidden this pointer
//     bit 1: 2 extra params
//     bit 5: different dispatch path
//     bit 7: 1 extra param
//     bit 8: special handling
//   Uses a large switch statement with 18+ calling convention variants.

// Borland RTL — EhCleanup @ 1138:124c (FUN_1138_124c); linked, not
//   authored
//   Cleans up exception handling state after a catch block completes.

// Borland RTL — ThrowException @ 1138:13f9 (FUN_1138_13f9); linked, not
//   authored
//   Throws a C++ exception. Sets up the exception object, copies
//   parameters, and triggers the unwind mechanism.

// Borland RTL — CatchBegin @ 1138:19d6 (FUN_1138_19d6); linked, not
//   authored
//   Called at entry to a catch block. Sets up the catch handler state.

// Borland RTL — CatchEnd @ 1138:19db (FUN_1138_19db); linked, not
//   authored
//   Called at exit from a catch block. Cleans up catch state.

// Borland RTL — EhUnwindStack @ 1138:1a93 (FUN_1138_1a93); linked, not
//   authored
//   Performs stack unwinding during exception propagation. Walks the
//   exception registration chain, calling destructors for each frame.
//   (The 1000:4aa2 rethrow re-entry lands here — wave-34 law.)

// Borland RTL — EhFrameSet @ 1138:1f7e (FUN_1138_1f7e); linked, not
//   authored
//   Sets up an exception handling frame for the current function.
//   Links into the registration chain at 0x14.

// Borland RTL — EhFrameRestore @ 1138:1fd0 (FUN_1138_1fd0); linked, not
//   authored
//   Restores exception handling state after unwinding past a frame.

// Borland RTL — TypeDescGet @ 1138:214d (FUN_1138_214d); linked, not
//   authored
//   Returns the RTTI type descriptor for a given class.

// Borland RTL — RttiQuery @ 1138:2216 (FUN_1138_2216); linked, not
//   authored
//   RTTI query — checks if an object implements a given interface.

// Borland RTL — DynamicCast @ 1138:2296 (FUN_1138_2296); linked, not
//   authored
//   Implements dynamic_cast by walking the class hierarchy.

// Borland RTL — ExceptionCopyCtor @ 1138:2540 (FUN_1138_2540); linked,
//   not authored
//   Calls the copy constructor for an exception object being thrown.

// Borland RTL — FrameHandlerRestore @ 1138:273b (FUN_1138_273b); linked,
//   not authored
//   Alternate frame handler restore for nested exception handling.

// Borland RTL — HandlerDispatch @ 1138:27b0 (FUN_1138_27b0); linked, not
//   authored
//   Generic exception handler that dispatches to the appropriate
//   catch clause based on type matching.

// Borland RTL — Rethrow @ 1138:2c51 (FUN_1138_2c51); linked, not authored
//   Re-throws the current exception (no new object created).

// Borland RTL — CallTerminate @ 1138:2cc3 (FUN_1138_2cc3); linked, not
//   authored
//   Calls std::terminate() for unhandled exceptions.

// Borland RTL — CallUnexpected @ 1138:2d42 (FUN_1138_2d42); linked, not
//   authored
//   Calls std::unexpected() for exception specification violations.

// Borland RTL — StaticInitGuard @ 1138:3000 (FUN_1138_3000); linked, not
//   authored
//   Guard variable for static local initialization (one-time init).

// Borland RTL — AtexitRegister @ 1138:3106 (FUN_1138_3106); linked, not
//   authored
//   Registers a function to be called at program exit (atexit).

// Borland RTL — AtexitRegisterAlt @ 1138:31b7 (FUN_1138_31b7); linked,
//   not authored
//   Alternate atexit registration with additional context parameter.

// Borland RTL — FrameHandler3 @ 1138:35cc (FUN_1138_35cc); linked, not
//   authored
//   The main exception frame handler. Processes the exception dispatch
//   table to find matching catch clauses.

// Borland RTL — Unwind3 @ 1138:3890 (FUN_1138_3890); linked, not authored
//   Stack unwinder for the FrameHandler3 mechanism.

// Borland RTL — ReThrow3 @ 1138:3cb6 (FUN_1138_3cb6); linked, not
//   authored
//   Re-throw for the FrameHandler3 mechanism. (The scalar-deleting
//   destructor clones in seg 1000 scope-head into 1138:3cb6 — wave-34.)

// Borland RTL — Cleanup3 @ 1138:3cc9 (FUN_1138_3cc9); linked, not
//   authored
//   Cleanup handler for the FrameHandler3 mechanism.

// Borland RTL — LocalObjectDestruct @ 1138:3cdd (FUN_1138_3cdd); linked,
//   not authored
//   Calls destructors for local objects when a scope is exited
//   (normal or exceptional). Walks the local object destruction table.

// Borland RTL — LocalObjectsDestroy @ 1138:3d4e (FUN_1138_3d4e); linked,
//   not authored
//   Iterates a list of local objects and calls their destructors in
//   reverse order of construction.


// ========================================================================
// SEGMENT 1048: Engine Facade Band (5 functions)
// ========================================================================
// The HH16/UNLOCK app band in seg 1048 (NE row 12/14) is NOT MAIN16's
// text band: the wave-31 port (seg1048.rs) shows a facade object —
// ctor, init/fini hooks, a cursor-shape dispatcher, and an api fn.

// FacadeCtor @ 1048:0000 (FUN_1048_0000)
//   The facade constructor (rust: `facade_ctor_1048_0000`; called from
//   the scene-manager init path hh16_14ec). (The old
//   "EventDispatchInit" label was a role guess.)

// FacadeInit @ 1048:1cce (FUN_1048_1cce)
//   The facade init hook (rust seam: `init_1048_1cce` on the seg10a0
//   Hh16Env). (The old "ScriptCallback_OnDispose" label was wrong.)

// FacadeFini @ 1048:1ced (FUN_1048_1ced)
//   The facade fini hook (rust seam: `fini_1048_1ced`). (The old
//   "ScriptCallback_OnHide" label was wrong.)

// CursorShapeSet @ 1048:1d3a (FUN_1048_1d3a)
//   The LoadCursor/SetCursor shape dispatcher: six-entry cs jump table
//   maps shape−2 ∈ 0..5 → LoadCursor(0, 0x7f00/0x7f01/0x7f02),
//   "rotateCursor" (DGROUP 0x1238), no-op, "dragCursor" (DGROUP 0x1245);
//   si != 0 → SetCursor(si). LAW: seg1048.rs — the old
//   "ScriptCallback_OnShow" label was wrong.

// FacadeCall @ 1048:1e29 (FUN_1048_1e29)
//   The facade api fn (rust seam: `fn_1048_1e29` on the Seg10b0Api).
//   (The old "ScriptCallback_OnNew" label was unverified.)


// ========================================================================
// SEGMENT 10f8: Memory Buffer Roster (14 functions)
// ========================================================================
//
// Manages fixed-size memory buffers for the engine. Used for offscreen
// bitmaps, sound buffers, and temporary work areas. The port models the
// band as the slot "roster" (hh16_10f8.rs).

// RosterNew @ 10f8:0021 (FUN_10f8_0021)
//   Allocates a fixed-size memory roster block (rust:
//   `roster_new_0021`). Returns far pointer. (Old label "BufferAlloc".)

// RosterDispose @ 10f8:0324 (FUN_10f8_0324)
//   Releases a previously allocated roster block (rust:
//   `roster_dispose_0324`). (Old label "BufferFree".)

// Additional: get/set buffer size, get buffer pointer, resize, etc.


// ========================================================================
// SEGMENT 1060: GPort Save/Restore Band (4 functions, large)
// ========================================================================
//
// The graphics-port ("gport") band: save/restore of drawn bits around a
// rect, plus the record-level cleanup siblings (hh16_10f0.rs /
// seg_tails_b.rs).

// GportSave @ 1060:486b (FUN_1060_486b)
//   GPort save bits: (h far, rect far) — saves the frame bits low→high
//   around a rect. (~150 lines.)

// GportRestore @ 1060:49b5 (FUN_1060_49b5)
//   GPort restore bits: (h far, b far, rect, a far) — restores the saved
//   bits. (~250 lines.)

// GportRecClear @ 1060:67a1 (FUN_1060_67a1)
//   GPort record clear: (rec far32, 0 dword) — sibling method of the
//   save/restore pair (near call 0x498d; seg_tails_b.rs `local_67a1`).
//   (The old "BitmapPaletteOperation" label was a section-header guess.)

// GportRecRestoreTail @ 1060:67dd (FUN_1060_67dd)
//   GPort record restore tail: (rec far32, saved dword) — runs after
//   `[rec+0x1b] = [p2+0xc] − [p2+4]` in the restore flow (seg_tails_b.rs
//   `local_67dd`). (The old "BitmapPixelManipulation" label was a guess.)


// ========================================================================
// SEGMENT 1028: AppEventMessage / Idle-Op Band (2 functions)
// ========================================================================
// HH16 seg 1028 registers the "AppEventMessage" window message
// (DAT_1150_11da / id at DGROUP 0x11d8), posts it, filters it, and
// dispatches idle ops through to the 10b0 band (hh16_tails.rs).

// IdleOpDispatch @ 1028:006d (FUN_1028_006d)
//   Five-case jump table (`jmp word cs:[bx+0xaf]`, bx=2*op) driving the
//   10b0 idle ops: case 0 → 10b0:0c15 (0x570e staged-text scratch),
//   case 2 → 10b0:0c3b, case 4 → 10b0:0d1a; cases 1/3/default empty.
//   (Old label "Helper1, purpose unclear".)

// AppEventFilter @ 1028:00b9 (FUN_1028_00b9)
//   The AppEventMessage filter: if [0x11d8] != 0 and msg->+2 (MSG.hwnd)
//   matches, dispatch msg->+4 through IdleOpDispatch and return 1; else
//   return 0. Called from TranslateAndDispatch before accelerator
//   handling. (Old label "Helper2".)


// ========================================================================
// SEGMENT 1070: Utility Functions (5 functions)
// ========================================================================

// UtilityGetSetProperty @ 1070:099e (FUN_1070_099e)
//   Get or set a property value on an engine object.

// UtilityCallbackDispatch @ 1070:09d6 (FUN_1070_09d6)
//   Dispatches to a registered callback function.

// UtilityPropertyAccessor1 @ 1070:0a0e (FUN_1070_0a0e)
//   Reads a property from an engine data structure.

// UtilityPropertyAccessor2 @ 1070:0b21 (FUN_1070_0b21)
//   Reads a property from an engine data structure.

// UtilityPropertyAccessor3 @ 1070:0c8a (FUN_1070_0c8a)
//   Reads a property from an engine data structure.


// ========================================================================
// SEGMENT 1078: Module Helpers (4 functions)
// ========================================================================

// ModuleInit @ 1078:0000 (FUN_1078_0000)
//   Initializes a sub-module of the engine (rust: `init_1078_0000`).
//   Sets up data structures and registers with the module system.
//   (~80 lines.)

// ModuleCleanup @ 1078:0079 (FUN_1078_0079)
//   Cleans up a sub-module during engine shutdown.

// ModuleGetProperty @ 1078:0320 (FUN_1078_0320)
//   Returns a property value from a module's data structure.

// ModuleSetProperty @ 1078:036d (FUN_1078_036d)
//   Sets a property value in a module's data structure.


// ========================================================================
// SEGMENT 1108: Small Helpers (4 functions)
// ========================================================================

// Small accessor/helper functions for engine data structures.
// Likely simple getters/setters for widget or scene properties.


// ========================================================================
// SEGMENT 1130: Minor Helpers (7 functions)
// ========================================================================

// Small utility functions. Likely linked list operations, pointer
// manipulation, or simple arithmetic helpers.


// ========================================================================
// SEGMENT 1008: Device-Record Table Band (5 functions)
// ========================================================================
// The record table at DGROUP [0x76c]/[0x770]: 0x6D0-byte records, id at
// +6, name count at +0x129, first name at +0x12b, name stride 0x121
// (hh16_tails.rs). The sound-device census reads confirmed the ids.

// NetSetupDialogProc @ 1008:0289 (FUN_1008_0289)
//   Dialog procedure for configuring network/sound settings.
//   Processes WM_INITDIALOG, WM_COMMAND (OK/Cancel/Browse/Help).
//   Uses GetOpenFileName for file browsing, WritePrivateProfileString
//   for saving configuration.

// SoundDeviceProbe @ 1008:075e (FUN_1008_075e)
//   Bool probe: nonzero iff SoundDeviceGetWord (FUN_1008_120e) finds a
//   record for the id.

// SoundDeviceFindByName @ 1008:0f82 (FUN_1008_0f82)
//   Walks the record table under the base record for `a`; stricmps the
//   far name `b` against each record's +0x12b name (stride 0x121); on
//   match returns the (c : name) far pair. (The old
//   "SoundDeviceEnumerate" label — kept as the role description.)

// SoundDeviceFindById @ 1008:11a4 (FUN_1008_11a4)
//   Linear scan of the record table at DAT_1150_076C for a matching
//   device ID. Each entry is 0x6D0 bytes (1768 bytes).

// SoundDeviceGetWord @ 1008:120e (FUN_1008_120e)
//   Finds the record by id and returns its +2 word (0 if absent).
//   (The old "SoundDeviceGetCurrent" label — kept as the role
//   description.)
