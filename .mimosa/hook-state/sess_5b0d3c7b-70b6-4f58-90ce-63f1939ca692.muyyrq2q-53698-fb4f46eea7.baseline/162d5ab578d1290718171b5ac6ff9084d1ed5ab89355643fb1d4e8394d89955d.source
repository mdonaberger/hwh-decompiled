/*
 * HH16.EXE — Import Thunks, Sound Engine, Engine Init, Borland RTL
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments:
 *   11e0 (245 functions) — Windows API Import Address Table (IAT thunks)
 *   10e0 (54 functions)  — Sound engine core (qwave, waveOut, Mac SND)
 *   1110 (37 functions)  — Engine init, WndProc, DDE, error dialogs
 *   1138 (33 functions)  — Borland C++ 4.x runtime (EH, RTTI, RTL)
 *   1050 (19 functions)  — Resource/script helpers, channel slots
 *   1058 (15 functions)  — MAIN16.DLL interface stubs
 *   1048 (5 functions)   — Event/script dispatch callbacks
 *   10f8 (14 functions)  — Memory buffer management
 *   1060 (4 functions)   — GDI bitmap operations (large)
 *   1028 (2 functions)   — Helper functions
 *   1070 (5 functions)   — Utility functions
 *   1078 (4 functions)   — Module helpers
 *   1108 (4 functions)   — Small helpers
 *   1130 (7 functions)   — Minor helpers
 *   1008 (5 functions)   — Network dialog & sound configuration
 *
 * Raw Ghidra output: decomp/hh16_raw.c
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
// SEGMENT 1050: Resource/Script Helpers & Channel Slots (19 functions)
// ========================================================================

// FUN_1050_129e @ 1050:129e — ResourceOpen
//   Attempt to open a resource file. Tries primary path first, then
//   falls back to alternate directory, then retries. Sets output flag
//   to 1 on success. Returns 0 on success, negative error code on failure.

// FUN_1050_1335 @ 1050:1335 — StubSuccess
//   Empty stub that returns 0 (success). Used as placeholder callback.

// FUN_1050_134c @ 1050:134c — InvalidateRegion
//   Invalidates a region on the window by delegating to FUN_1118_01ad.

// FUN_1050_136f @ 1050:136f — AllocChannelSlot
//   Scans 10 channel slots (base 0x5730, stride 0x101 bytes each).
//   Marks the first free slot as busy. Returns 0 on success with slot
//   index in *param_3, or 0xFFD6 if all 10 slots are occupied.

// FUN_1050_13d9 @ 1050:13d9 — FreeChannelSlot
//   Marks a channel slot as free. Returns 0 on success, 0xFFDA if
//   index out of range or slot not in use.

// FUN_1050_141b @ 1050:141b — GetChannelSlotPtr
//   Returns far pointer to slot data (base 0x5730) if index is valid
//   and slot is in use. Returns 0 otherwise.

// FUN_1050_145c @ 1050:145c — SetDefaultAddress
//   Sets a default memory address (0x613A) if param_2 is null.
//   Used to provide fallback storage for resource operations.

// FUN_1050_1499 @ 1050:1499 — ReadResourceHex
//   Reads a hex-encoded string from an INI file via GetPrivateProfileString,
//   then converts the hex pairs (0-9, A-F, a-f) to raw bytes. Writes
//   output to param_7, byte count to *param_9. String refs:
//   "AdjustColorTable", "UseResFile_emulation_passed_refN"

// FUN_1050_1696 @ 1050:1696 — GetProfileStringFromResource
//   Wrapper for GetPrivateProfileString using a resource file handle.
//   Returns 0 on success, 0xFF3F if no handle, 0xFF40 if no string found.

// FUN_1050_179c @ 1050:179c — UseResFileReadHex
//   Stack-frame shim for ReadResourceHex. Rearranges stack parameters
//   from caller convention and delegates to FUN_1050_1499.

// FUN_1050_18ec @ 1050:18ec — GetProfileStringNoSection
//   Calls GetProfileStringFromResource with null section name (reads
//   from default section).

// FUN_1050_19ba @ 1050:19ba — NoOp (breakpoint target)
//   Empty stub function used as a convenient breakpoint location for
//   error/assertion handlers throughout the engine.

// FUN_1050_19cf @ 1050:19cf — AllocSpriteTextBuffer
//   Allocates a 500-byte buffer via FUN_10a8_03dd (sprite alloc) and
//   stores the far pointer at global 0x62CA. Calls FUN_10a8_0740
//   on the buffer (likely zero-fill).

// FUN_1050_1a11 @ 1050:1a11 — FreeSpriteTextBuffer
//   Frees the sprite text buffer at 0x62CA using FUN_1120_0ddd (free),
//   then zeros the global pointer.

// FUN_1050_1ac5 @ 1050:1ac5 — NoOp2
//   Another empty stub. Returns void.

// FUN_1050_1ada @ 1050:1ada — ScriptErrorCheck
//   If param_1 is 0 (indicating no active script), displays the error
//   message "attempt to use script %s having no play function" via
//   FUN_10a8_0e38 (likely a dialog or log). Returns param_1.

// FUN_1050_1b2c @ 1050:1b2c — MergeSortedLists
//   Complex merge-join of two sorted arrays with callback comparison.
//   Uses 0x7FFF as sentinel value (end-of-list). Walks two input lists,
//   merges equal values, invokes param_2 callback for each match.
//   Returns 1 if callback returned non-zero, 0 otherwise.

// FUN_1050_1d9c @ 1050:1d9c — CompareValues
//   Compares two int values. Returns (value << 8) | 1 if equal,
//   or just (value << 8) if different.

// FUN_1050_1dc7 @ 1050:1dc7 — GetSpriteDataById
//   Calls FUN_10a8_0185 with param_1/param_2, stores result in *param_3.
//   Returns true if result is non-zero.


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

// FUN_1058_0000 @ 1058:0000 — ModuleCheckDirty
//   Checks if the dirty flag at 0x1314 is set. If so, clears it and
//   calls FUN_1080_00f6 (invalidate), then sets flag at s_ScanRgnRects+0x0F.

// FUN_1058_002b @ 1058:002b — ModuleClearDirty
//   Clears dirty flags on "ScanRgnRects" state (offsets 0x0E and 0x0F).
//   Calls FUN_1080_0127 first.

// FUN_1058_0056 @ 1058:0056 — ModuleInvalidate
//   Delegates to FUN_1088_00f0 (invalidate with 4 params).

// FUN_1058_00aa @ 1058:00aa — ModuleDispatch1
//   Dispatches through vtable offset 0x04 if no dirty flags are set.
//   Called when the engine needs to invoke a DLL function.

// FUN_1058_00e8 @ 1058:00e8 — ModuleDispatch2
//   Dispatches through vtable offset 0x08 if no dirty flags, then
//   calls ModuleCheckDirty (FUN_1058_0000) to flush pending changes.

// FUN_1058_0134 @ 1058:0134 — ModuleDispatch3
//   Dispatches through vtable offset 0x0C with param_1/param_2/param_3,
//   then calls ModuleCheckDirty.

// FUN_1058_016e @ 1058:016e — ModuleDispatch4
//   Dispatches through vtable offset 0x1C with param_1/param_2.

// FUN_1058_01a0 @ 1058:01a0 — ModuleDispatch5
//   Dispatches through vtable offset 0x10 with param_1.

// FUN_1058_01d0 @ 1058:01d0 — ModuleDispatch6
//   Dispatches through vtable offset 0x14 with no extra params.

// FUN_1058_01fc @ 1058:01fc — ModuleGetSomething
//   Complex function that flushes dirty state, then dispatches through
//   different vtables depending on flag at s_ScanRgnRects+0x0F:
//   - If 0: dispatches through 0x6350 vtable
//   - If 1: dispatches through 0x62D6 vtable
//   Returns the result of the dispatch.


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

// FUN_10e0_08ae @ 10e0:08ae — SoundInit
//   Full sound engine initialization. Clears channel bitmask array,
//   registers "qwave_Next_Message" window message, zeros per-channel
//   data, sets buffer states to 'D'(one), calls ClearSoundChannels,
//   then opens wave output device via FUN_10e0_237f (22kHz, 16-bit, mono).
//   Returns the registered message ID on success, 0 on failure.

// FUN_10e0_0938 @ 10e0:0938 — SoundShutdown
//   Full sound engine shutdown. Clears channels, closes wave device,
//   frees spool buffer at 0x203C, frees all 6 wave buffers.

// FUN_10e0_002a @ 10e0:002a — ClearChannelBitmask
//   Zeros the 2048-entry channel bitmask array at 0x7834.

// FUN_10e0_05d6 @ 10e0:05d6 — ClearSoundChannels
//   Zeros per-channel structures. If param_1==0, clears all 4 channels.
//   Otherwise clears only the specified channel (1-4). Also clears
//   the 30-entry callback table for matching channels.

// --- Wave Device Management ---

// FUN_10e0_237f @ 10e0:237f — OpenWaveDevice
//   Opens the wave output device with waveOutOpen. Params: sample rate,
//   bits per sample, channels. Sets up the device handle at 0x2024.

// FUN_10e0_0814 @ 10e0:0814 — CloseWaveDevice
//   Closes the wave output device. Resets device, unprepares all 'P'
//   (playing) headers, then calls waveOutClose. Zeros handle and counters.

// FUN_10e0_24d4 @ 10e0:24d4 — PrepareWaveHeader
//   Prepares a wave header via waveOutPrepareHeader for submission
//   to the wave device.

// FUN_10e0_22dd @ 10e0:22dd — SubmitWaveBuffers
//   Writes prepared wave headers to the wave output device via waveOutWrite.

// FUN_10e0_02bd @ 10e0:02bd — UnprepareWaveHeader
//   Wrapper for waveOutUnprepareHeader. Decrements active block count
//   at 0x201C and advances buffer position.

// --- Sound Playback Pipeline ---

// FUN_10e0_09be @ 10e0:09be — QwaveServiceLoop
//   Main sound service routine. If fewer than 4 blocks are queued,
//   gets the next sound to play, prepares the header, and submits.
//   Loops until 4 blocks are queued or no more sounds pending.
//   Calls ServiceFlaggedSounds at the end.

// FUN_10e0_0a76 @ 10e0:0a76 — SoundMessagePump
//   Runs a PeekMessage/TranslateMessage/DispatchMessage loop to
//   process sound-related Windows messages. Two modes: if sound
//   playing (0x2022), just pump; otherwise also process "qwave Next Message".

// FUN_10e0_0bd2 @ 10e0:0bd2 — SoundTick
//   Main sound processing tick called from timer. If not re-entering,
//   runs the message pump, processes completed buffers, and invokes
//   pending callbacks from the 30-entry callback table at 0x7744.

// FUN_10e0_0cc1 @ 10e0:0cc1 — TimedSoundTick
//   Throttled version of SoundTick — only processes if 100ms has
//   elapsed since the last tick (timestamp at 0x2040).

// FUN_10e0_0b43 @ 10e0:0b43 — RotatePreparedBuffers
//   Scans buffer state array looking for 'P'(laying) buffers with
//   the WHDR_DONE bit set. Calls CompleteSoundBuffer for each.

// FUN_10e0_0bb5 @ 10e0:0bb5 — DoubleRotateBuffers
//   Calls RotatePreparedBuffers twice to ensure all completed buffers
//   are processed.

// FUN_10e0_0ec3 @ 10e0:0ec3 — CompleteSoundBuffer
//   Handles completion of a wave buffer. Registers per-voice callbacks,
//   unprepares the wave header, marks slot 'D'(one), decrements active
//   block count. Calls QwaveServiceLoop to keep the pipeline full.

// FUN_10e0_0f9b @ 10e0:0f9b — QwaveMMDone
//   waveOut callback for block completion. Validates buffer pointer
//   with IsBadWritePtr, walks the sound chain marking blocks as done,
//   then unprepares the header.

// FUN_10e0_1157 @ 10e0:1157 — QwaveMMCloseLog
//   Logs "qwaveMMClose" debug message, returns 1.

// FUN_10e0_0e8c @ 10e0:0e8c — QwaveMMOpenLog
//   Logs "qwaveMMOpen" debug message, returns 1.

// --- Sound Resource Loading ---

// FUN_10e0_039d @ 10e0:039d — FindSoundResource
//   Finds a sound resource by fourcc code 'snd ' (0x20646E73) and
//   resource ID via FUN_1018_14D8.

// FUN_10e0_0468 @ 10e0:0468 — GetSoundBlock
//   Finds a sound resource and validates its type (must be 1 or 2).
//   Returns the sound block pointer, or NULL if invalid.

// FUN_10e0_04c6 @ 10e0:04c6 — CreateSoundObject
//   Allocates a new sound scene object. Creates a sprite buffer (0x54
//   bytes), initializes type and flags, attaches to scene lifecycle.
//   If sound type is not 1 or 2, frees the buffer and returns NULL.

// FUN_10e0_12f2 @ 10e0:12f2 — ParseSoundFormat
//   Parses a sound resource header. Supports type 1 (Mac SND format)
//   and type 2 (Windows WAV format). Fills in the WAVEFORMATEX-like
//   structure at param_2: sample rate, bit depth, buffer size, data offset.
//   String ref: "zz_sps_%d_stereo_%d_size_"

// FUN_10e0_14ff @ 10e0:14ff — LoadAndParseSound
//   Large function (~200 lines). Allocates sound buffer, loads resource
//   data, parses the format. If data > 0x20000 bytes, enables spooling
//   mode (flag 0x20). Calls ParseSoundFormat and sets up playback.

// FUN_10e0_16c4 @ 10e0:16c4 — LoadSoundWrapper
//   Loads a sound resource then parses its format. Frees buffer on failure.

// FUN_10e0_123d @ 10e0:123d — MixAudioSamples
//   Mixes two audio sample buffers by adding corresponding 16-bit samples.
//   Clamps results to [-32768, 32767] (saturating addition).

// --- Sound Channel Management ---

// FUN_10e0_11db @ 10e0:11db — FindFreeChannel
//   Finds the first unused channel slot (channels 1-4). Returns channel
//   index (1-4), or 0 if all are occupied.

// FUN_10e0_0053 @ 10e0:0053 — StopSoundById
//   Stops a sound by finding its resource and calling character stop.

// FUN_10e0_03d3 @ 10e0:03d3 — StopSoundChannel
//   Pauses character animation, finds the sound resource, then resumes.

// FUN_10e0_0107 @ 10e0:0107 — ProcessPendingSounds
//   Iterates all 2048 channel bitmask entries. For each set bit, checks
//   if the sound is still playing (via FUN_10e0_17f4). If not, stops it.

// FUN_10e0_172c @ 10e0:172c — FindSoundByOffset2
//   Searches all 4 channels' linked lists for a sound whose data[2]
//   field matches param_1.

// FUN_10e0_1790 @ 10e0:1790 — FindSoundByOffset3
//   Searches all 4 channels' linked lists for a sound whose data[3]
//   field matches param_1.

// FUN_10e0_17f4 @ 10e0:17f4 — FindSoundBySpriteId
//   Searches all 4 channels' linked lists for a sound whose sprite ID
//   (at offset +0x32) matches param_1.

// FUN_10e0_1859 @ 10e0:1859 — ReleaseSoundObject
//   Releases a sound scene object. If not spooling (flag 0x20 clear),
//   frees the sound data block. If spooling, frees the resource handle.
//   Checks bitmask to avoid double-free. Calls scene free (FUN_1120_0833).

// FUN_10e0_19aa @ 10e0:19aa — ServiceFlaggedSounds
//   Walks all 4 channels. For each sound with the service flag (0x10)
//   set in its status byte, removes it from the list and calls
//   ReleaseSoundObject.

// FUN_10e0_0d68 @ 10e0:0d68 — MarkChannelServiceNeeded
//   Walks a channel's linked list and sets the service flag (0x10)
//   on every sound object.

// FUN_10e0_0db1 @ 10e0:0db1 — MarkAllChannelsService
//   If param_1==0, marks all 4 channels for service. Otherwise marks
//   only the specified channel. Then calls ServiceFlaggedSounds.

// FUN_10e0_077e @ 10e0:077e — RegisterSoundCallback
//   Adds a callback entry to the 30-slot table at 0x7744. Each entry
//   is {far_ptr, channel, flag}. Error: "MAXCALLBACKS_Exceeded".

// --- Buffer Rotation ---

// FUN_10e0_1a6a @ 10e0:1a6a — AllocateWaveBuffers
//   Allocates 6 wave output buffers (0x4000 bytes each) if not already
//   allocated. Stores far pointers at 0x772C-0x772E.

// FUN_10e0_1aaf @ 10e0:1aaf — PrepareNextBuffer
//   Sets up the next buffer in rotation. Selects the next buffer from
//   the 6-slot pool (based on current index at 0x758C), clears channel
//   state, and prepares the wave header.

// FUN_10e0_1b30 @ 10e0:1b30 — RotatePrepBuffers
//   Advances to the next buffer in the rotation (circular, max 5).
//   Sets buffer state to 'P'(laying), stores data size at 0x7588.

// FUN_10e0_1bb4 @ 10e0:1bb4 — InitBufferRotation
//   Prepares the first buffer, fills it with silence (0x800 = PCM center),
//   then calls RotatePrepBuffers to start the rotation.

// FUN_10e0_1bf9 @ 10e0:1bf9 — ReadSoundData
//   Reads bytes from a sound resource into the current buffer. For
//   spooling sounds (flag 0x20), reads from scene resource. For normal
//   sounds, calculates offset from base pointer. Handles 8-bit sample
//   expansion if bit depth is 8.

// FUN_10e0_1ce8 @ 10e0:1ce8 — FillWaveBuffer
//   Large function (~180 lines). Fills a wave buffer with sound data.
//   Handles format conversion (8-bit unsigned to 16-bit signed), mono
//   to stereo duplication, and sample interpolation. Advances read
//   position and detects end-of-data for buffer rotation callbacks.

// FUN_10e0_2108 @ 10e0:2108 — PlaySoundData
//   Main sound playback entry point. Allocates a mixing buffer, calls
//   FillWaveBuffer for 4 buffers in sequence, validates data pointers
//   with IsBadHugeReadPtr, handles sample mixing and copying, then
//   calls RotatePrepBuffers to submit.

// FUN_10e0_22f6 @ 10e0:22f6 — GetNextSoundToPlay
//   Dequeues the next pending sound from the channel's linked list.

// --- Mac SND Conversion ---

// FUN_10e0_2692 @ 10e0:2692 — AddMacSND (qwaveAddMacSND)
//   Converts a Mac SND resource to Windows WAV format. Reads the Mac
//   sound header, extracts sample data, and reformats for waveOut.
//   String ref: "qwaveAddMacSND"

// FUN_10e0_2781 @ 10e0:2781 — GetMacSNDInfo
//   Reads Mac SND resource header to extract format information
//   (sample rate, sample count, sound type).

// FUN_10e0_27cb @ 10e0:27cb — CreateEmptyWave (qwaveCreateEmptyWave)
//   Creates a silent wave buffer with specified parameters.
//   String ref: "CreateEmptyWave"

// FUN_10e0_27fc @ 10e0:27fc — FreeWaveSND (qwaveFreeWaveSND)
//   Frees a previously allocated sound wave resource.
//   String ref: "freeWaveSND"

// --- qwave API ---

// FUN_10e0_2b6d @ 10e0:2b6d — QwaveAddCallback
//   Registers a callback to be invoked when a sound finishes playing.
//   String ref: "qwaveAddCallback"

// FUN_10e0_2bdf @ 10e0:2bdf — QwaveStop
//   Stops a sound on a specific channel. Sends "qwaveStop" message.
//   String ref: "qwaveStop"

// FUN_10e0_2c76 @ 10e0:2c76 — QwavePlay
//   Starts playing a sound on a channel. Main entry point for game code
//   to trigger sound effects and speech.


// ========================================================================
// SEGMENT 1110: Engine Initialization, WndProc & Error Dialogs (37 functions)
// ========================================================================

// --- Error Dialogs ---

// FUN_1110_0000 @ 1110:0000 — ShowErrorDialog
//   Displays a MessageBox with up to 5 string parameters. Calls
//   FUN_1000_14B6 to load each non-null string, then MESSAGEBOX.
//   Used throughout the engine for all user-facing error messages.

// --- Engine Initialization ---

// FUN_1110_05be @ 1110:05be — EngineInitialize
//   THE MAIN ENGINE STARTUP SEQUENCE (~270 lines). Called from WinMain.
//   Steps:
//     1. FUN_1110_052f — Get module path
//     2. FUN_1110_04e9 — Check for existing instance (singleton)
//     3. SETMESSAGEQUEUE — Start at 64, retry down to 8
//     4. SETHANDLECOUNT(0x28) — Set file handle count to 40
//     5. Load DLLs (FUN_1000_156C)
//     6. FUN_1000_4B6F — Install FPE signal handler
//     7. LOADACCELERATORS — Load "MenuBarAccel"
//     8. FUN_10a8_0080 — Init sprite manager (alloc 0x100)
//     9. FUN_10c0_0afc — Get engine configuration
//    10. FUN_1110_0362 — Check display mode (must be 256-color)
//    11. FUN_1110_041b — Check minimum memory
//    12. FUN_10a8_014E — Init engine window
//    13. FUN_1120_0000 — Init timer system
//    14. FUN_10a0_14EC — Init scene manager (-1 = CD check failed)
//    15. FUN_10e0_08AE — Init sound engine
//    16. FUN_1128_07BE — Init event queue
//    17. FUN_10c0_0F32 — Init config system
//    18. FUN_1110_0789 — EngineShutdown (cleanup on success)
//   Error messages:
//     "Unable_to_allocate_message_queue"
//     "Unable_to_install_FPE_signal"
//     "Can_only_run_with_a_256_color_display"
//     "Can_only_run_with_a_256_color_screen_size"
//     "This_application_could_not_find_the_engine_DLL"
//     "System_resources_have_been_used_up"
//     "Please_make_sure_that_the_CD_is..."
//     "Requires_16_bit_sound"

// FUN_1110_0789 @ 1110:0789 — EngineShutdown
//   Full engine cleanup sequence (reverse of init):
//     1. FUN_1110_139C — Scene composition done
//     2. FUN_10e0_0DB1 — Mark all sound channels for service
//     3. FUN_10e0_0938 — Sound engine shutdown
//     4. FUN_10a0_1CE1 — Scene manager shutdown
//     5. FUN_1018_177A — Scene query shutdown
//     6. FUN_1110_0774 — Stub (placeholder)
//     7. Memory allocation checks ("Allocation_before/after_CleanUpMemoryMap")
//     8. FUN_1120_012F — Timer system shutdown
//     9. FUN_1110_0774 — Stub (placeholder)

// FUN_1110_07ed @ 1110:07ed — EngineQuit
//   Calls EngineShutdown then FATALAPPEXIT with "Quitting".

// --- Display / Memory Checks ---

// FUN_1110_0362 @ 1110:0362 — CheckDisplayMode
//   Verifies the display is in 256-color mode. Gets DC, checks
//   GETDEVICECAPS(BITSPIXEL) == 8 and GETDEVICECAPS(PLANES) == 1.
//   Error: "Can_only_run_with_a_256_color_display/screen_size".

// FUN_1110_041b @ 1110:041b — CheckMemory
//   Verifies minimum free memory. Reads "Min_Memory" from INI,
//   compares against GETFREESPACE. Error: "Can_only_run_with_X_or_more_bytes".

// FUN_1110_04e9 @ 1110:04e9 — FindExistingWindow
//   Uses FINDWINDOW("Mac_Window") to check if another instance is
//   running. If found, brings it to front and returns true.

// FUN_1110_052f @ 1110:052f — GetModulePath
//   Gets the module's file path via GETMODULEFILENAME, strips the
//   filename to get the directory path. Sets up for DLL loading.

// --- DDE (Dynamic Data Exchange) ---

// @DDECALLBACK$QUIUINX7HCONV__NX5HSZ__T4NX10HDDEDATA__ULUL @ 1110:013f — DDECallback
//   DDEML callback function. Handles DDE messages:
//     - 0x8002 (XTYP_DISCONNECT): returns 0
//     - 0x1062 (XTYP_WILDCONNECT): validates service/topic match
//     - 0x4050 (XTYP_REQUEST): processes data request, creates response
//     - 0x80C2 (XTYP_ADVISE): returns 0

// FUN_1110_0265 @ 1110:0265 — DDE_Initialize
//   Initializes DDE conversation. Creates string handles for "System"
//   and app topic, registers the DDE callback. Uses TOOLHELP functions
//   Ordinal_2 (InterruptRegister), Ordinal_21/22 (GlobalEntryHandle/Module),
//   Ordinal_27 (TerminateApp).

// FUN_1110_02fe @ 1110:02fe — DDE_Shutdown
//   Closes DDE conversation. Frees string handles, calls Ordinal_3
//   (InterruptUnregister) and Ordinal_22 (GlobalEntryModule).

// --- Window Management ---

// FUN_1110_00d7 @ 1110:00d7 — CreateEngineWindow
//   Creates the main engine window. Registers window class, creates the
//   window with "Too_many_rects_in_one_time_slice" as title placeholder,
//   sets up dirty rect tracking (max 100 rects), and stores window handle.
//   Calls FUN_1080_00C0 to complete setup.

// @WNDPROC$QPX6HWND__UIUIL @ 1110:0C19 — WndProc
//   THE MAIN WINDOW PROCEDURE (~700+ lines). Dispatches Windows messages:
//     WM_CREATE, WM_DESTROY, WM_PAINT, WM_TIMER, WM_SIZE, WM_ACTIVATE,
//     WM_LBUTTONDOWN, WM_LBUTTONUP, WM_RBUTTONDOWN, WM_RBUTTONUP,
//     WM_MOUSEMOVE, WM_KEYDOWN, WM_SYSKEYDOWN, WM_COMMAND, WM_HSCROLL,
//     WM_VSCROLL, WM_DISPLAYCHANGE, WM_INITMENUPOPUP, WM_MENUSELECT,
//     and the registered "qwave Next Message".

// FUN_1110_139c @ 1110:139c — SceneCompositionDone
//   Finalizes scene composition. Called during engine shutdown.

// FUN_1110_1400 @ 1110:1400 — SetEngineWindow
//   Sets the engine's main window handle (stored at 0x8A4C).

// FUN_1110_143b @ 1110:143b — GetEngineWindow
//   Returns the engine's main window handle from 0x8A4C.

// FUN_1110_145a @ 1110:145a — GetEngineDC
//   Gets a device context for the engine window via GETDC.

// FUN_1110_1479 @ 1110:1479 — ReleaseEngineDC
//   Releases a device context for the engine window via RELEASEDC.

// --- Message Dispatch ---

// FUN_1110_08e3 @ 1110:08e3 — TranslateAndDispatch
//   Main message dispatcher. If dialog active, uses ISDIALOGMESSAGE.
//   Otherwise checks for special key 0x12 (Alt), tries accelerator
//   translation, then falls through to TRANSLATEMESSAGE/DISPATCHMESSAGE.

// FUN_1110_088a @ 1110:088a — TranslateAccelerator
//   Attempts to translate an accelerator key using the loaded accelerator
//   table at 0x8B4C. Returns 1 if translated (message consumed).

// FUN_1110_0974 @ 1110:0974 — MainEventLoop
//   THE MAIN EVENT LOOP (~170 lines). Runs until quit flag at 0x341E:
//     1. Get high-speed timer tick
//     2. Process callbacks via FUN_1038_00D0
//     3. Release engine DC via FUN_1110_1479
//     4. Update engine window via FUN_1110_0816
//     5. Check display change via FUN_1110_18E5
//     6. Inner loop: PEEKMESSAGE → TranslateAndDispatch
//     7. Process DLL events via FUN_1058_01FC
//     8. Sprite tick via FUN_10a8_10C5
//     9. Process callbacks via FUN_1038_0105
//    10. Exit when 0x341E flag set

// --- Window Handlers ---

// FUN_1110_0af2 @ 1110:0af2 — SetQuitFlag
//   Sets the quit flag at 0x341E to 1, causing the main event loop to exit.

// FUN_1110_0b0c @ 1110:0b0c — HandleWindowClose
//   Gets the front window via FUN_1128_0F40, calls close handlers.

// FUN_1110_0b79 @ 1110:0b79 — HandleWindowCommand
//   Processes a WM_COMMAND from window controls. Gets the DLL module
//   vtable from 0x6350 and dispatches.

// FUN_1110_0be0 @ 1110:0be0 — HandleDialogDispatch
//   Releases DC, then dispatches to FUN_1090_003A for dialog processing.

// FUN_1110_0816 @ 1110:0816 — UpdateEngineWindow
//   Gets scene rect, calls FUN_1120_103C (timer update) and
//   FUN_1088_148B (refresh), then invalidates via FUN_1058_0056.

// FUN_1110_1607 @ 1110:1607 — HandleTimerTick
//   Processes WM_TIMER messages. Calls timer manager.

// FUN_1110_16c4 @ 1110:16c4 — HandleRepaint
//   Processes WM_PAINT messages. Calls the render pipeline.

// FUN_1110_1850 @ 1110:1850 — HandleSizeChange
//   Processes WM_SIZE messages. Updates engine dimensions.

// FUN_1110_187d @ 1110:187d — HandleActivate
//   Processes WM_ACTIVATE messages. Updates engine active state.

// FUN_1110_18e5 @ 1110:18e5 — HandleDisplayChange
//   Processes WM_DISPLAYCHANGE. Checks if display mode changed.

// FUN_1110_19ca @ 1110:19ca — HandleKeyDown
//   Processes WM_KEYDOWN. Forwards to script/input handler.

// FUN_1110_1a7d @ 1110:1a7d — HandleSysKeyDown
//   Processes WM_SYSKEYDOWN. Handles Alt+key combinations.

// FUN_1110_1bc3 @ 1110:1bc3 — HandleMouseDown
//   Processes WM_LBUTTONDOWN/WM_RBUTTONDOWN. Hit-tests scene objects.

// FUN_1110_1c0d @ 1110:1c0d — HandleMouseUp
//   Processes WM_LBUTTONUP/WM_RBUTTONUP. Completes click interaction.

// FUN_1110_1c5c @ 1110:1c5c — HandleMouseMove
//   Processes WM_MOUSEMOVE. Updates cursor and hover state.

// FUN_1110_0774 @ 1110:0774 — StubReturn
//   Empty function used as placeholder in the init/shutdown sequence.


// ========================================================================
// SEGMENT 1138: Borland C++ 4.x Runtime (33 functions)
// ========================================================================
//
// This segment contains the Borland C++ 4.x runtime library support code
// linked into HH16.EXE. It provides:
//   - C++ exception handling (throw, catch, unwind, rethrow)
//   - RTTI (Run-Time Type Information) support
//   - Class hierarchy type comparison
//   - Virtual dispatch helpers
//   - RTL initialization and task management
//   - Local object destruction (scope exit)
//
// Key data structures:
//   0x10-0x14 — Exception registration chain head
//   DAT_1150_3FE0-3FE2 — Exception handling state
//   DAT_1150_4108-410A — RTL heap info
//   DAT_1150_4126-412A — RTL task data

// FUN_1138_0000 @ 1138:0000 — ExceptionRegisterFrame
//   Registers an exception handling frame on the chain at 0x14.
//   Stores BX, AX, stack pointer, priority table pointer, and two
//   string references ("PlayMoviSndBufferWin" sentinel, "Too_many_rects"
//   sentinel). This is the __CxxRegisterExceptionObject preamble.

// FUN_1138_030b @ 1138:030b — GetExceptionTypeInfo
//   Given an object pointer and offset, walks the vtable to find the
//   type descriptor at offset 0x1A of the base class info.

// FUN_1138_0363 @ 1138:0363 — RTLInit
//   Runtime library initialization. Called at program startup.
//   Sets up DGROUP segment reference (DAT_1150_4126), initializes
//   RTL task structure, sets exception state at DAT_1150_3FE0/3FE2.

// FUN_1138_09c7 @ 1138:09c7 — CompareTypeInfo (strcmp equivalent)
//   Compares two far type-info descriptors. Checks segment match first,
//   then compares contents via vtable offset + name pointer. Returns
//   1 if equal, 0 if different.

// FUN_1138_0a64 @ 1138:0a64 — SearchBaseClass
//   Recursively searches a class hierarchy for a matching base class
//   type descriptor. Walks the base class array, checks each entry
//   and its children (if flag bit 2 set). Used for dynamic_cast and
//   catch matching.

// FUN_1138_0bb5 @ 1138:0bb5 — CompareClassHierarchy
//   Compares two class hierarchy entries for is-a relationship.
//   Checks CV qualifiers (bits 0x10, 0x400, 0x3000), walks up the
//   inheritance chain (following offsets +6/+8) to find a match.
//   Returns 1 if param_1 is-a param_3.

// FUN_1138_0dfe @ 1138:0dfe — IsExceptionTypeMatch
//   Determines if a thrown exception matches a catch clause type.
//   Uses CompareClassHierarchy for direct match, then checks base
//   classes (following offset +6/+8 for indirect match).

// FUN_1138_0efd @ 1138:0efd — CallDestructor
//   Dispatches a destructor or handler call based on parameter flags.
//   The param_6 bits encode calling convention and parameter types:
//     bit 0: this pointer vs no this
//     bit 2: hidden this pointer
//     bit 1: 2 extra params
//     bit 5: different dispatch path
//     bit 7: 1 extra param
//     bit 8: special handling
//   Uses a large switch statement with 18+ calling convention variants.

// FUN_1138_124c @ 1138:124c — ExceptionCleanup
//   Cleans up exception handling state after a catch block completes.

// FUN_1138_13f9 @ 1138:13f9 — ThrowException
//   Throws a C++ exception. Sets up the exception object, copies
//   parameters, and triggers the unwind mechanism.

// FUN_1138_19d6 @ 1138:19d6 — BeginCatch
//   Called at entry to a catch block. Sets up the catch handler state.

// FUN_1138_19db @ 1138:19db — EndCatch
//   Called at exit from a catch block. Cleans up catch state.

// FUN_1138_1a93 @ 1138:1a93 — UnwindStack
//   Performs stack unwinding during exception propagation. Walks the
//   exception registration chain, calling destructors for each frame.

// FUN_1138_1f7e @ 1138:1f7e — SetExceptionFrame
//   Sets up an exception handling frame for the current function.
//   Links into the registration chain at 0x14.

// FUN_1138_1fd0 @ 1138:1fd0 — RestoreExceptionFrame
//   Restores exception handling state after unwinding past a frame.

// FUN_1138_214d @ 1138:214d — GetTypeDescriptor
//   Returns the RTTI type descriptor for a given class.

// FUN_1138_2216 @ 1138:2216 — QueryInterface
//   RTTI query — checks if an object implements a given interface.

// FUN_1138_2296 @ 1138:2296 — DynamicCast
//   Implements dynamic_cast by walking the class hierarchy.

// FUN_1138_2540 @ 1138:2540 — CopyConstructor
//   Calls the copy constructor for an exception object being thrown.

// FUN_1138_273b @ 1138:273b — FrameHandlerRestore
//   Alternate frame handler restore for nested exception handling.

// FUN_1138_27b0 @ 1138:27b0 — GenericExceptionHandler
//   Generic exception handler that dispatches to the appropriate
//   catch clause based on type matching.

// FUN_1138_2c51 @ 1138:2c51 — ReThrowException
//   Re-throws the current exception (no new object created).

// FUN_1138_2cc3 @ 1138:2cc3 — CallTerminate
//   Calls std::terminate() for unhandled exceptions.

// FUN_1138_2d42 @ 1138:2d42 — CallUnexpected
//   Calls std::unexpected() for exception specification violations.

// FUN_1138_3000 @ 1138:3000 — GuardVariableInit
//   Implements guard variables for static local initialization.
//   Ensures thread-safe one-time initialization.

// FUN_1138_3106 @ 1138:3106 — AtExitRegister
//   Registers a function to be called at program exit (atexit).

// FUN_1138_31b7 @ 1138:31b7 — AtExitRegister2
//   Alternate atexit registration with additional context parameter.

// FUN_1138_35cc @ 1138:35cc — FrameHandler3
//   The main exception frame handler. Processes the exception dispatch
//   table to find matching catch clauses.

// FUN_1138_3890 @ 1138:3890 — Unwind3
//   Stack unwinder for the FrameHandler3 mechanism.

// FUN_1138_3cb6 @ 1138:3cb6 — ReThrow3
//   Re-throw for the FrameHandler3 mechanism.

// FUN_1138_3cc9 @ 1138:3cc9 — Cleanup3
//   Cleanup handler for the FrameHandler3 mechanism.

// FUN_1138_3cdd @ 1138:3cdd — LocalObjectDestruction
//   Calls destructors for local objects when a scope is exited
//   (normal or exceptional). Walks the local object destruction table.

// FUN_1138_3d4e @ 1138:3d4e — DestroyLocalObjects
//   Iterates a list of local objects and calls their destructors in
//   reverse order of construction.


// ========================================================================
// SEGMENT 1048: Event/Script Dispatch Callbacks (5 functions)
// ========================================================================

// FUN_1048_0000 @ 1048:0000 — EventDispatchInit
//   Initializes the event dispatch system.

// FUN_1048_1cce @ 1048:1cce — ScriptCallback_OnDispose
//   Script callback invoked when a scene object is disposed.
//   Calls the "on dispose" handler in the script engine.

// FUN_1048_1ced @ 1048:1ced — ScriptCallback_OnHide
//   Script callback invoked when a scene object is hidden.
//   Calls the "on hide" handler in the script engine.

// FUN_1048_1d3a @ 1048:1d3a — ScriptCallback_OnShow
//   Script callback invoked when a scene object is shown (~50 lines).
//   Makes the object visible and triggers a redraw of the affected area.

// FUN_1048_1e29 @ 1048:1e29 — ScriptCallback_OnNew
//   Script callback invoked when a new scene object is created.
//   Calls the "on new" handler in the script engine.


// ========================================================================
// SEGMENT 10f8: Memory Buffer Management (14 functions)
// ========================================================================
//
// Manages fixed-size memory buffers for the engine. Used for offscreen
// bitmaps, sound buffers, and temporary work areas.

// FUN_10f8_0021 @ 10f8:0021 — BufferAlloc
//   Allocates a fixed-size memory buffer. Returns far pointer.

// FUN_10f8_0324 @ 10f8:0324 — BufferFree
//   Releases a previously allocated buffer.

// Additional: get/set buffer size, get buffer pointer, resize, etc.


// ========================================================================
// SEGMENT 1060: GDI Bitmap Operations (4 functions, large)
// ========================================================================
//
// Large functions for complex GDI bitmap operations. These handle
// bitmap scaling, color conversion, and palette manipulation.

// FUN_1060_486b @ 1060:486b — BitmapScaleOperation (~150 lines)
//   Scales a bitmap to a new size using GDI operations.

// FUN_1060_49b5 @ 1060:49b5 — BitmapColorOperation (~250 lines)
//   Complex color conversion or palette mapping for a bitmap.

// FUN_1060_67a1 @ 1060:67a1 — BitmapPaletteOperation
//   Manipulates bitmap palette entries.

// FUN_1060_67dd @ 1060:67dd — BitmapPixelManipulation
//   Direct pixel-level bitmap manipulation.


// ========================================================================
// SEGMENT 1028: Helper Functions (2 functions)
// ========================================================================

// FUN_1028_006d @ 1028:006d — Helper1
//   Small utility function, purpose unclear from decompilation.

// FUN_1028_00b9 @ 1028:00b9 — Helper2
//   Small utility function. Called from message dispatch path.


// ========================================================================
// SEGMENT 1070: Utility Functions (5 functions)
// ========================================================================

// FUN_1070_099e @ 1070:099e — UtilityGetSetProperty
//   Get or set a property value on an engine object.

// FUN_1070_09d6 @ 1070:09d6 — UtilityCallbackDispatch
//   Dispatches to a registered callback function.

// FUN_1070_0a0e @ 1070:0a0e — UtilityPropertyAccessor1
//   Reads a property from an engine data structure.

// FUN_1070_0b21 @ 1070:0b21 — UtilityPropertyAccessor2
//   Reads a property from an engine data structure.

// FUN_1070_0c8a @ 1070:0c8a — UtilityPropertyAccessor3
//   Reads a property from an engine data structure.


// ========================================================================
// SEGMENT 1078: Module Helpers (4 functions)
// ========================================================================

// FUN_1078_0000 @ 1078:0000 — ModuleInit (~80 lines)
//   Initializes a sub-module of the engine. Sets up data structures
//   and registers with the module system.

// FUN_1078_0079 @ 1078:0079 — ModuleCleanup
//   Cleans up a sub-module during engine shutdown.

// FUN_1078_0320 @ 1078:0320 — ModuleGetProperty
//   Returns a property value from a module's data structure.

// FUN_1078_036d @ 1078:036d — ModuleSetProperty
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
// SEGMENT 1008: Network Dialog & Sound Configuration (5 functions)
// ========================================================================

// WINNETSETUPDIALOGPROC @ 1008:0289 — NetworkSetupDialog
//   Dialog procedure for configuring network/sound settings.
//   Processes WM_INITDIALOG, WM_COMMAND (OK/Cancel/Browse/Help).
//   Uses GetOpenFileName for file browsing, WritePrivateProfileString
//   for saving configuration.

// FUN_1008_075e @ 1008:075e — SoundDeviceCheckAvailable
//   Checks if a sound output device is available on the system.

// FUN_1008_0f82 @ 1008:0f82 — SoundDeviceEnumerate
//   Enumerates available sound output devices.

// FUN_1008_11a4 @ 1008:11a4 — SoundDeviceFindById
//   Searches the sound device table at DAT_1150_076C for a matching
//   device ID. Each entry is 0x6D0 bytes (1768 bytes).

// FUN_1008_120e @ 1008:120e — SoundDeviceGetCurrent
//   Returns the currently selected sound device from the configuration.
