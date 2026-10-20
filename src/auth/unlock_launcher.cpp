/// @file unlock_launcher.cpp
/// @brief Annotated decompilation of UNLOCK.EXE from Hollywood High (1996)
///
/// ARCHITECTURE OVERVIEW
/// =====================
/// UNLOCK.EXE is a Win16 NE (New Executable) application compiled with
/// Borland C++ 4.x using the ObjectWindows Library (OWL) framework.
///
/// Its role is specifically as a DDE LAUNCHER - it does NOT contain the
/// registration algorithm itself. The actual key validation lives in
/// MAIN16.DLL segment 51 (see KEYGEN.md for the full reversal).
///
/// Execution flow:
///   1. entry (FUN_1000_0000) -> Borland CRT init -> INITTASK/INITAPP
///   2. OwlWinMain (FUN_1110_05ae) -> OWL WinMain: message queue, accelerators
///   3. DdeClientInit (FUN_1110_0265) -> DDEML initialization (DdeInitialize)
///   4. DDE callback handles XTYP_ transactions with MAIN16.DLL
///   5. Dialog/UI management via OWL window classes
///   6. Script loading via GetProcAddress("_SCRIPTMAIN")
///
/// BINARY DETAILS
/// ==============
/// - Format:       New Executable (NE), Windows 3.10
/// - Linker:       v7.1 (Borland)
/// - Entry:        CS:IP = 0001:0000
/// - Stack:        SS:SP = 002b:0000
/// - Heap:         0x1000 initial, 0x2000 stack
/// - Segments:     57 total (code + data, moveable/discardable)
/// - Functions:    1,248 total
/// - Named export: "entry" only; all others FUN_ auto-named
///
/// BORLAND OWL PATTERNS
/// =====================
/// - StackCheck (FUN_1000_41cb) is called at the start of nearly every OWL method.
///   It's the stack-check/exception-handling prologue (stack overflow guard).
/// - thunk_FUN_* functions at segment boundaries are indirect-call wrappers
///   used for cross-segment far calls in the NE format.
/// - LOCK()/UNLOCK() macros appear in printf's float formatting (SprintfCore, FUN_1000_24ce)
///   - these are Borland FPU semaphore calls for 8087 emulation safety.
/// - DAT_1150_* symbols live in segment 0x1150, the application's auto data
///   segment (DGROUP). Offset 0x46c8 is the BSS start, zeroed in entry().
/// - s_* symbols are string literals in the read-only data segment.
///
/// DDE PROTOCOL
/// ============
/// The DDE callback (@DDECALLBACK) handles:
///   - 0x8002 (XTYP_DISCONNECT) -> returns 0
///   - 0x1062 (XTYP_ADVREQ / WM_DDE_REQUEST) -> validates service/topic
///   - 0x8001 (XTYP_ERROR) -> formats error via _fcvt (Ordinal_16)
///   - 0x80C2 (XTYP_UNREGISTER) -> returns 0
///
/// String handles created:
///   - "System" topic (stored at 0x812c:812e)
///   - Service name from instance data (stored at 0x8130:8132)
///
/// NOTATION
/// ========
/// Ghidra couldn't fully decompile many Win16 API thunks. Functions in
/// segment 1208 are Win16 API import stubs (halt_baddata = just a far jmp).
/// "Ordinal_N" calls are DDEML ordinals from USER.EXE:
///   Ordinal_2  = DdeInitialize (APPCLASS_STANDARD)
///   Ordinal_3  = DdeUninitialize
///   Ordinal_16 = DdeCreateDataHandle (via _fcvt helper)
///   Ordinal_21 = DdeCreateStringHandle
///   Ordinal_22 = DdeFreeStringHandle
///   Ordinal_27 = DdeNameService
///
/// Source: Ghidra decompilation of UNLOCK.EXE from Hollywood High CD-ROM
/// See also: KEYGEN.md, README.md

#include <cstdint>

// ============================================================================
// SECTION 1: ENTRY POINT AND CRT INITIALIZATION
// ============================================================================

/// Main entry point for UNLOCK.EXE.
/// Called by the Windows 3.1 kernel after loading the NE executable.
///
/// Ghidra address: 1000:0000
/// NE header: CS:IP=0001:0000, SS:SP=002b:0000
///
/// Flow:
///   1. Zero-initialize BSS (0x3ef2 bytes from 0x46c8)
///   2. WAITEVENT - synchronize with Windows event subsystem
///   3. INITAPP - register application with Borland RTL
///   4. On failure: MESSAGEBOX error, exit via INT 21h
///   5. Detect CPU mode (GETWINFLAGS):
///      - WF_80x87 (bit 0) -> FPU present, set flag
///      - WF_ENHANCED (bit 10) -> Win386 enhanced mode
///      - CPU type bits (3:1) -> processor level
///   6. Run static initializers (StaticInit, FUN_1000_011e)
///   7. Call OWL WinMain (OwlWinMain, FUN_1110_05ae)
///   8. Run static destructors (StaticDtor, FUN_1000_0162)
///
/// Note: AltEntry (FUN_1000_000c) at 1000:000c is an identical copy (alternate entry?)
// entry @ 1000:0000 (FUN_1000_0000)
void entry(void)
{
    undefined *puVar1;
    code *pcVar2;
    char *pcVar3;
    uint uVar4;
    undefined2 uVar5;
    int iVar6;
    undefined2 in_BX;
    undefined2 unaff_SI;
    undefined2 unaff_DI;
    undefined *puVar7;
    undefined2 unaff_ES;
    undefined2 unaff_SS;
    undefined4 uVar8;
    char *pcVar9;

    // Segment 1 info: offset 0x0a00, 5376 bytes, code/discardable/moveable/preload
    pcVar9 = (char *)0x0;

    // Borland RTL internal init
    RtlExcInit(0);

    // Win16 kernel: initialize task (returns instance data on success)
    uVar8 = INITTASK();
    if ((int)uVar8 != 0) {
        // Set PSP segment selector
        *(undefined2 *)0x14 = 0xffff;

        // BSS base address (DGROUP:0x46c8)
        puVar7 = (undefined *)0x46c8;

        // Save register-based instance parameters to DGROUP:
        DAT_1150_0038 = unaff_ES;   // hPrevInstance (far pointer segment)
        DAT_1150_003a = unaff_DI;   // hPrevInstance offset part
        DAT_1150_003c = unaff_SI;   // lpCmdLine segment
        DAT_1150_003e = in_BX;      // lpCmdLine offset
        DAT_1150_0040 = (int)((ulong)uVar8 >> 0x10);  // hInstance (high word)

        // Zero-fill BSS segment (0x3ef2 = 16114 bytes)
        for (iVar6 = 0x3ef2; iVar6 != 0; iVar6 = iVar6 + -1) {
            puVar1 = puVar7;
            puVar7 = puVar7 + 1;
            *puVar1 = 0;
        }

        // Synchronize with Windows event queue
        WAITEVENT();

        // Initialize Borland RTL application framework
        // s_global_index_out_of_range_1150_11f3 is the app name string
        // + 0x15 skips past "Global index out of range" prefix
        // (actually points to module name in the NE header)
        pcVar9 = (char *)s_global_index_out_of_range_1150_11f3 + 0x15;
        pcVar3 = (char *)INITAPP((char *)s_global_index_out_of_range_1150_11f3 + 0x15);

        if (DAT_1150_00b8 != 0) {
            // INITAPP failed - show error and null out
            pcVar9 = pcVar3;
            MESSAGEBOX((char *)s_global_index_out_of_range_1150_11f3 + 0x15,
                        0x1010, 0xa6, 0x1150, 0x76, 0x1150);
            pcVar3 = (char *)0x0;
        }

        if (pcVar3 != (char *)0x0) {
            // Success path - detect hardware capabilities

            // INT 21h/AH=30h - get DOS version, stored in DAT_1150_0042
            pcVar2 = (code *)swi(0x21);
            DAT_1150_0042 = (*pcVar2)();

            // GETWINFLAGS returns system configuration flags
            uVar4 = GETWINFLAGS();
            if ((uVar4 & 1) != 0) {
                // WF_80x87 - FPU coprocessor present
                DAT_1150_0032 = 8;
            }
            if ((uVar4 & 0x400) != 0) {
                // WF_ENHANCED - running under Win386 enhanced mode
                DAT_1150_0036 = 1;
            }
            // CPU type: bits 3:1, mapped to processor level
            DAT_1150_0034 = (uVar4 & 0xe) >> 1;
            if (((DAT_1150_0034 & 4) == 0) && (DAT_1150_0034 != 0)) {
                DAT_1150_0034 = DAT_1150_0034 + 1;
            }

            // Run C++ static initializers (priority-ordered callback dispatch)
            StaticInit();

            // *** CALL OWL WINMAIN ***
            // Passes: hInstance, hPrevInstance, cmdLine, cmdShow
            uVar5 = OwlWinMain(DAT_1150_0040, DAT_1150_003e,
                                   DAT_1150_0038, DAT_1150_003c, DAT_1150_003a);

            // If not exiting via atexit, invoke exit handler
            if (DAT_1150_0049 == 0) {
                Exit(uVar5);
            }

            // Run atexit()/static destructor chain
            ExitAtexit();

            // Run low-priority finalization callbacks
            StaticDtor(0x46aa, 0x467a);
            return;
        }
    }

    // Failure path: exit code 0xFF, terminate via INT 21h
    Exit(0xff, pcVar9);
    pcVar2 = (code *)swi(0x21);
    (*pcVar2)();
    return;
}

// ============================================================================
// SECTION 2: OWL APPLICATION INITIALIZATION (WinMain equivalent)
// ============================================================================

/// OwlWinMain @ 1110:05ae (FUN_1110_05ae) — OWL WinMain implementation
///
/// This is the REAL application entry point after CRT init. It:
///   1. Determines the EXE path via GETMODULEFILENAME
///   2. Checks for previous instance (single-instance enforcement)
///   3. Sets up the message queue (SETMESSAGEQUEUE, tries down to size 8)
///   4. Initializes OWL application object
///   5. Installs FPE (floating point exception) signal handler
///   6. Loads accelerators (MenuBarAccel resource)
///   7. Initializes DDE client (DdeClientInit, FUN_1110_0265)
///   8. Loads UnMain16.DLL ("UnMain" string at 0x8134)
///   9. Creates main window (OwlClassRegister, FUN_1128_07be -> REGISTERCLASS + CREATEWINDOW)
///  10. Enters OWL message loop (MessageLoop, FUN_1110_0741)
///
/// Key strings referenced:
///   s_WinMain_1150_2e81               - "WinMain"
///   s_Unable_to_install_FPE_signal     - error message
///   s_Unable_to_allocate_message_queue - error message
///   s_MenuBarAccel_1150_2e89           - accelerator table name
///   s_UnMain_1150_2e96                 - "UnMain" DLL name
///   s_Mac_Window_1150_3430             - window class name
///   s____Please_make_sure_that_the_CD  - CD-ROM error message
///
/// Error paths:
///   - Message queue alloc failure -> FATALAPPEXIT
///   - CD-ROM access failure -> ShowError (FUN_1110_0000, formatted MessageBox)
///   - 16-bit sound requirement -> ShowError (FUN_1110_0000)
///
/// Returns: message loop exit code
// OwlWinMain @ 1110:05ae (FUN_1110_05ae)
undefined2 __stdcall16far OwlWinMain(void)
{
    // ... see raw decompilation at line 36432 for full body ...
    // Key sequence:
    //   GetModulePath()          - get module filename (EXE path)
    //   CheckPrevInstance()      - check for previous instance
    //   SETMESSAGEQUEUE(64..8)   - allocate message queue, retry down
    //   InstallFpe()             - install FPE handler
    //   LOADACCELERATORS(...)    - load MenuBarAccel
    //   OwlAppInit()             - OWL app init
    //   Strncpy("UnMain")        - construct DLL path
    //   DdeConnect()             - DDE client connect
    //   DdeTransact()            - DDE transaction
    //   OwlFrameInit()           - OWL frame window init
    //   OwlRegCheck()            - additional OWL setup
    //   OpenResourceFile()       - open main resource/data file
    //   SoundCheck()             - sound system check
    //   OwlClassRegister()       - register class + create window
    //   OwlMainWindowCreate()    - OWL main window init
    //   MessageLoop()            - ENTER MESSAGE LOOP
    return 0;
}

// ============================================================================
// SECTION 3: DDE CLIENT IMPLEMENTATION
// ============================================================================

/// _DDECALLBACK @ 1110:013f (FUN_1110_013f) — DDEML Callback function
///
/// This is the Borland OWL TDdeClientConv callback. The mangled name
/// decodes to a DDE callback with parameters:
///   UINT wType, UINT wFmt, HCONV hConv, HSZ hsz1, HSZ hsz2,
///   HDDEDATA hData, ULONG_PTR lData1, ULONG_PTR lData2
///
/// Handles these DDE transaction types:
///   0x8002 (XTYP_DISCONNECT) -> returns 0 (acknowledge disconnect)
///   0x8001 (XTYP_ERROR)      -> formats error string, copies to buffer
///   0x1062 (XTYP_ADVREQ)     -> validates service/topic match
///   0x80C2 (XTYP_UNREGISTER) -> returns 0
///
/// Service validation at 0x1062 checks:
///   - 0x812c:812e == hsz1 (service string handle)
///   - 0x8130:8132 == hsz2 (topic string handle)
///
/// Uses DDEML ordinals:
///   Ordinal_16 = DdeCreateDataHandle (for error data)
///   Strstr (FUN_1000_1634) = strstr (string search in DDE data)
///   Strcpy (FUN_1000_156c) = strcpy (copy DDE response)
// _DDECALLBACK @ 1110:013f (FUN_1110_013f)
undefined2 __stdcall16far _DDECALLBACK(void)
{
    // ... see raw decompilation at line 35922 for full body ...
    // Transaction dispatch:
    //   if (wType == 0x8002) return 0;                    // XTYP_DISCONNECT
    //   if (wType == 0x1062) {                             // XTYP_ADVREQ
    //       return (service == stored && topic == stored);
    //   }
    //   if (wType == 0x8001) {                             // XTYP_ERROR
    //       // Format error via _fcvt, create DDE data handle
    //       Ordinal_16(...);
    //       // Search for delimiters, copy result
    //       Strstr(); // strstr
    //       Strcpy(); // strcpy
    //   }
    //   if (wType == 0x80C2) return 0;                    // XTYP_UNREGISTER
    return 0;
}

/// DdeClientInit @ 1110:0265 (FUN_1110_0265) — DDE client initialization
///
/// Sets up DDEML client connection:
///   1. Clears instance handle at 0x8128
///   2. DdeInitialize (Ordinal_2) with callback at 1110:013f
///      - APPCLASS_STANDARD (0x20)
///      - Callback = @_DDECALLBACK in segment 1110
///   3. On success:
///      a. DdeCreateStringHandle (Ordinal_21) for service name
///         - Stored at 0x812c:812e
///      b. DdeCreateStringHandle for "System" topic
///         - String: s_System_1150_2d41
///         - Stored at 0x8130:8132
///      c. DdeNameService (Ordinal_27) to register the service
///         - filters = 0 (register), service = service handle
///         - hwnd frame = 0x8134 (UnMain window)
///
/// If DdeInitialize fails, the function returns immediately (DDE disabled).
// DdeClientInit @ 1110:0265 (FUN_1110_0265)
void __cdecl16far DdeClientInit(void)
{
    // ... see raw decompilation at line 36034 for full body ...
}

/// DdeClientCleanup @ 1110:02fe (FUN_1110_02fe) — DDE client cleanup
///
/// Disconnects DDE client:
///   1. DdeFreeStringHandle (Ordinal_22) for service name (0x812c)
///   2. DdeFreeStringHandle for topic (0x8130)
///   3. DdeUninitialize (Ordinal_3) with instance handle
///   4. Clears instance handle at 0x8128
// DdeClientCleanup @ 1110:02fe (FUN_1110_02fe)
void __cdecl16far DdeClientCleanup(void)
{
    // ... see raw decompilation at line 36117 for full body ...
}

/// DdeConnect @ 1110:0362 (FUN_1110_0362) — DDE connect/execute transaction
///
/// Initiates DDE conversation:
///   1. Calls ShowError (FUN_1110_0000, formatted message display) on failure
///   2. Establishes DDE connection to server
///   3. Sends DDE execute transaction
///
/// Returns: success flag (nonzero = connected)
// DdeConnect @ 1110:0362 (FUN_1110_0362)
undefined2 __cdecl16far DdeConnect(void)
{
    // ... see raw decompilation at line 36154 for full body ...
}

/// DdeTransact @ 1110:041b (FUN_1110_041b) — DDE transaction with server
///
/// Performs DDE request/execute after connection established.
/// Returns success code.
// DdeTransact @ 1110:041b (FUN_1110_041b)
int __cdecl16far DdeTransact(void)
{
    // ... see raw decompilation at line 36264 for full body ...
}

/// CheckPrevInstance @ 1110:04d9 (FUN_1110_04d9) — DDE previous instance check
///
/// Checks if another instance of UNLOCK.EXE is already running.
/// If so, brings the existing window to front and returns true.
///
/// Uses: BRINGWINDOWTOTOP, SETACTIVEWINDOW
// CheckPrevInstance @ 1110:04d9 (FUN_1110_04d9)
bool __cdecl16far CheckPrevInstance(void)
{
    // ... see raw decompilation at line 36337 for full body ...
}

/// GetModulePath @ 1110:051f (FUN_1110_051f) — Module filename resolver
///
/// Gets the full path of UNLOCK.EXE via GETMODULEFILENAME,
/// then strips the filename to get the directory path.
/// Appends the window class name for later use.
// GetModulePath @ 1110:051f (FUN_1110_051f)
void __cdecl16far GetModulePath(void)
{
    // ... see raw decompilation at line 36396 for full body ...
}

/// ShowError @ 1110:0000 (FUN_1110_0000) — Formatted error display
/// (map candidate "inform" was hh16_1110.rs — wrong binary, dropped; census role used)
///
/// Displays a MessageBox with up to 5 format string arguments.
/// Each non-NULL parameter is concatenated via Strcat (FUN_1000_14b6).
/// This is the OWL message display function for DDE errors.
// ShowError @ 1110:0000 (FUN_1110_0000)
void __cdecl16far ShowError(long param_1, long param_2, long param_3,
                                 long param_4, long param_5)
{
    // Concatenate all non-NULL string parameters, then MessageBox
    Strcpy();       // strcpy base message
    if (param_1 != 0) Strcat();  // strcat param 1
    if (param_2 != 0) Strcat();  // strcat param 2
    if (param_3 != 0) Strcat();  // strcat param 3
    if (param_4 != 0) Strcat();  // strcat param 4
    if (param_5 != 0) Strcat();  // strcat param 5
    Strcat();       // strcat final piece
    MESSAGEBOX();
}

/// DdeClientConv @ 1110:00d7 (FUN_1110_00d7) — DDE client conversation setup
///
/// Creates DDE client conversation object:
///   1. If hConv != 0, initiates connection via DdeClientConnect (FUN_10c0_0ede)
///   2. Sets up DDEML string handles
///   3. Creates OWL TDdeClientConv object (DdeDataCreate, FUN_1118_00d6)
///   4. Associates with OWL window (OwlObjectCtor, FUN_1080_00c0)
// DdeClientConv @ 1110:00d7 (FUN_1110_00d7)
void __cdecl16far DdeClientConv(void)
{
    // ... see raw decompilation at line 35848 for full body ...
}

// ============================================================================
// SECTION 4: OWL WINDOW MANAGEMENT
// ============================================================================

/// OwlClassRegister @ 1128:07be (FUN_1128_07be) — OWL window class registration
///
/// Registers the main window class if not already registered:
///   1. Stores module handle in s_Debugger_called + 0x10
///   2. If param_2 == 0 (first instance):
///      - Sets up WNDCLASS structure:
///        style = 0x002b (CS_HREDRAW|CS_VREDRAW|CS_BYTEALIGNCLIENT)
///        icon = LOADICON(0x802)
///        cursor = LOADCURSOR(IDC_ARROW = 0x812)
///        background = GETSTOCKOBJECT(LTGRAY_BRUSH = 0x81c)
///        class name from s_global_index_out_of_range + 0x15
///        module instance at 0x839
///      - Calls REGISTERCLASS
// OwlClassRegister @ 1128:07be (FUN_1128_07be)
void __cdecl16far OwlClassRegister(undefined2 param_1, int param_2,
                                  undefined4 param_3)
{
    // ... see raw decompilation at line 41035 for full body ...
}

/// OwlWindowCreate @ 1128:0987 (FUN_1128_0987) — OWL window creation
///
/// Creates the main application window:
///   - Window class: s_Mac_Window_1150_3430
///   - Title: s_Untitled_1150_3444 ("Untitled")
///   - Position/size from param_1 rect
///   - Parent: handle stored at s_Debugger_called + 0x10
///   - Menu: none (0)
///   - Instance: DGROUP (0x1000)
///
/// Uses CREATEWINDOW with the registered OWL class.
// OwlWindowCreate @ 1128:0987 (FUN_1128_0987)
void __cdecl16far OwlWindowCreate(undefined2 *param_1, undefined2 param_2,
                                  undefined2 param_3)
{
    // CREATEWINDOW(class, title, style, x, y, w, h, parent, menu, instance, params)
    // class = "Mac_Window", title = "Untitled"
}

/// OwlRectAdjust @ 1128:0841 (FUN_1128_0841) — OWL window geometry adjustment
///
/// Adjusts window rect based on style flags (like AdjustWindowRect):
///   - Uses GETSYSTEMMETRICS for border, caption, menu heights
///   - Handles WS_OVERLAPPED, WS_BORDER, WS_THICKFRAME, etc.
// OwlRectAdjust @ 1128:0841 (FUN_1128_0841)
void __cdecl16far OwlRectAdjust(ulong param_1, char param_2, int *param_3)
{
    // ... see raw decompilation at line 41075 for full body ...
}

// ============================================================================
// SECTION 5: SCRIPT LOADING AND DLL COMMUNICATION
// ============================================================================

/// GetScriptMain @ 10b0:0373 (FUN_10b0_0373) — Load DLL and get _SCRIPTMAIN entry point
/// (PROGRESS ledger law: GetProcAddress("_SCRIPTMAIN") — the dispatch-table seam)
///
/// After loading a script DLL, resolves its main entry point:
///   1. GETPROCADDRESS(hModule, "_SCRIPTMAIN") - the exported play function
///   2. On failure: reports "GetProcAddress failed" via OWL error handler
///      (OwlErrorDisplay, FUN_1050_19ba)
///
/// The _SCRIPTMAIN function is the callback that MAIN16.DLL or script DLLs
/// export for executing game scripts.
///
/// Returns: function pointer (0 on failure)
// GetScriptMain @ 10b0:0373 (FUN_10b0_0373)
undefined2 __cdecl16far GetScriptMain(void)
{
    long lVar1;
    lVar1 = GETPROCADDRESS(0x1000, (char *)s__SCRIPTMAIN_1150_12f1, unaff_SS);
    if (lVar1 == 0) {
        OwlErrorDisplay((char *)s_GetProcAddress_failed_1150_12fd);
    }
    return (int)lVar1;
}

/// LoadLibraryUsingPath @ 10b0:0321 (FUN_10b0_0321) — DLL loading with path search
/// (PROGRESS ledger law: UNLOCK.EXE 10b0, hwh-host::unlock_loader, ported)
///
/// Loads a DLL using OWL's LoadLibraryUsingPath mechanism.
/// On failure: reports via OwlErrorDisplay (FUN_1050_19ba) with s_LoadScript__LoadLibraryUsingPath
// LoadLibraryUsingPath @ 10b0:0321 (FUN_10b0_0321)
undefined2 __cdecl16far LoadLibraryUsingPath(undefined2 param_1, undefined2 param_2)
{
    uVar1 = OwlLoadLibrary(param_1, param_2, 1, &stack0xfff8);
    if (CONCAT22(unaff_SI, unaff_SS) != 0) {
        OwlErrorDisplay((char *)s_LoadScript__LoadLibraryUsingPath_1150_12c8);
        return 0;
    }
    return uVar1;
}

/// SpeechInit @ 1130:020e (FUN_1130_020e) — Speech DLL initialization
///
/// Initializes the text-to-speech subsystem:
///   1. Registers "SVSyncMessages" window message (REGISTERWINDOWMESSAGE)
///   2. Reads INI settings: [softvoice] section, maxdelay, __engine_ini
///   3. Loads SVTTS.dll and SVTRAN.dll (LOADLIBRARY)
///   4. Resolves SVOpenSpeech entry point
///   5. Initializes speech engine
///
/// Falls back to MESSAGEBOX on failure:
///   s_Speech_initialization_failed__1150_348e
// SpeechInit @ 1130:020e (FUN_1130_020e)
undefined2 __cdecl16far SpeechInit(void)
{
    // ... see raw decompilation at line 42191 for full body ...
}

/// SpeechProcResolve @ 1130:00aa (FUN_1130_00aa) — Speech proc resolver
///
/// Attempts multiple GetProcAddress lookups to find speech functions:
///   Tries multiple module/function name combinations before giving up.
///   On failure: MessageBox "Speech initialization failed" and increments
///   error counter at 0x346c.
// SpeechProcResolve @ 1130:00aa (FUN_1130_00aa)
undefined2 __cdecl16far SpeechProcResolve(undefined2 param_1, undefined2 param_2)
{
    // ... see raw decompilation at line 42113 for full body ...
}

// ============================================================================
// SECTION 6: BORLAND RTL (C RUNTIME LIBRARY) FUNCTIONS
// ============================================================================

/// StaticInit @ 1000:011e (FUN_1000_011e) — Static initializer dispatcher
///
/// Executes static constructors in ascending priority order.
/// Borland stores initializers as: {priority_byte, seg_flag, far_ptr}
/// entries in a table. This scans lowest-priority-first and calls each.
///
/// If seg_flag == 0: call as far (CS = 0x1000)
/// If seg_flag != 0: call with current CS
// StaticInit @ 1000:011e (FUN_1000_011e)
void __cdecl16near StaticInit(void)
{
    // Scans initializer table in ascending priority order
    // Each entry: [1 byte priority] [1 byte seg_flag] [4 bytes far ptr]
    // Marks executed entries with 0xFF to prevent re-execution
}

/// StaticDtor @ 1000:0162 (FUN_1000_0162) — Static destructor dispatcher
///
/// Same as StaticInit (FUN_1000_011e) but runs in DESCENDING priority order.
/// Called during application shutdown to run atexit() handlers.
// StaticDtor @ 1000:0162 (FUN_1000_0162)
void __cdecl16near StaticDtor(void)
{
    // Same pattern as _011e but scans highest-priority-first
}

/// GlobalResolve @ 1000:16a2 (FUN_1000_16a2) — Global memory function resolver
///
/// Lazily resolves KERNEL Global* API function pointers:
///   - GETMODULEHANDLE("KERNEL")
///   - GETPROCADDRESS for: GlobalAlloc, GlobalFree, GlobalLock,
///                         GlobalUnlock, GlobalHandle
///   - Stored at DAT_1150_84fe..DAT_1150_8510
///   - On failure: reports error and stores NULL
// GlobalResolve @ 1000:16a2 (FUN_1000_16a2)
void __cdecl16far GlobalResolve(void)
{
    // Resolves GlobalAlloc/Free/Lock/Unlock/Handle from KERNEL module
    // All 5 must succeed or it reports a fatal error
}

// Global memory wrappers - all lazy-resolve via GlobalResolve (FUN_1000_16a2):

// GlobalAllocWrap @ 1000:1767 (FUN_1000_1767)
void __cdecl16far GlobalAllocWrap(void) {
    if (!DAT_1150_84fe) GlobalResolve();
    (*DAT_1150_84fe)();  // GlobalAlloc
}

// GlobalFreeWrap @ 1000:178c (FUN_1000_178c)
void __cdecl16far GlobalFreeWrap(void) {
    if (!DAT_1150_8502) GlobalResolve();
    (*DAT_1150_8502)();  // GlobalFree
}

// GlobalLockWrap @ 1000:17ab (FUN_1000_17ab)
void __cdecl16far GlobalLockWrap(void) {
    if (!DAT_1150_8506) GlobalResolve();
    (*DAT_1150_8506)();  // GlobalLock
}

// GlobalUnlockWrap @ 1000:17ca (FUN_1000_17ca)
void __cdecl16far GlobalUnlockWrap(void) {
    if (!DAT_1150_850a) GlobalResolve();
    (*DAT_1150_850a)();  // GlobalUnlock
}

// GlobalHandleWrap @ 1000:17e9 (FUN_1000_17e9)
void __cdecl16far GlobalHandleWrap(void) {
    if (!DAT_1150_850e) GlobalResolve();
    (*DAT_1150_850e)();  // GlobalHandle
}

// ============================================================================
// SECTION 7: BORLAND THUNK WRAPPERS
// ============================================================================

// These are NE (New Executable) cross-segment call thunks.
// They exist at segment boundaries where Borland's linker placed indirect
// jump tables. Each thunk calls through a function pointer stored in DGROUP.
//
// The DAT_1150_46xx values are resolved at runtime during DLL loading.

// FloatFormatThunk @ 1000:3e26 (thunk_FUN_1000_027e)
// Delegates to: DAT_1150_466a -> fcvt/ecvt float conversion (FloatFormat, FUN_1000_027e)
void FloatFormatThunk(void) {
    (*DAT_1150_466a)();  // Indirect call to float formatting
}

// FloatScanThunk @ 1000:3e2a (thunk_FUN_1000_042c)
// Delegates to: DAT_1150_466e -> float parsing (strtod helper; FloatScan, FUN_1000_042c)
void __cdecl16near FloatScanThunk(void) {
    (*DAT_1150_466e)();
}

// FpuStoreThunk @ 1000:3e2e (thunk_FUN_1000_074f)
// Delegates to: DAT_1150_4670 -> FPU store operation (FpuStore, FUN_1000_074f)
void __cdecl16near FpuStoreThunk(void) {
    (*DAT_1150_4670)();
}

// FloatNoopThunk @ 1000:3e32 (thunk_FUN_1000_0747)
// Delegates to: DAT_1150_4672 (FloatNoop, FUN_1000_0747)
void __cdecl16near FloatNoopThunk(void) {
    (*DAT_1150_4672)();
}

// ============================================================================
// SECTION 8: ERROR REPORTING AND DIAGNOSTICS
// ============================================================================

/// TimeStamp @ 1000:4daa (FUN_1000_4daa) — Date/time formatter
///
/// Formats current date/time for error messages:
///   s__02d__02d__04d__2d__02d__02d__02 -> "%02d/%02d/%04d-%02d:%02d:%02d"
/// Writes to DGROUP:0x85a2
// TimeStamp @ 1000:4daa (FUN_1000_4daa)
undefined2 __cdecl16far TimeStamp(void)
{
    GetDate(&local_a);  // get date
    GetTime(&local_6);  // get time
    Sprintf(0x85a2, 0x1150,
                   "%02d/%02d/%04d-%02d:%02d:%02d",
                   year, month, day, hour, min, sec);
    return 0x85a2;
}

/// DiagWrite @ 1000:4e0c (FUN_1000_4e0c) — Diagnostic file writer
///
/// Opens diagnostic file, writes timestamp + message, closes.
/// Uses low-level file I/O: FileOpen (FUN_1000_360b), FileWrite (FUN_1000_3808),
/// DosClose (FUN_1000_359e).
// DiagWrite @ 1000:4e0c (FUN_1000_4e0c)
void __cdecl16far DiagWrite(undefined2 param_1, undefined2 param_2,
                                  undefined2 param_3, undefined2 param_4)
{
    iVar1 = FileOpen(param_1, param_2, 0x4944, 0x180);  // open file
    if (iVar1 != -1) {
        uVar2 = TimeStamp();       // get timestamp
        FileSeekHelper(iVar1, 0, 0, 2); // seek to end
        uVar3 = Strlen(uVar2);  // strlen
        FileWrite(iVar1, uVar2, uVar3); // write timestamp
        uVar2 = Strlen(param_3);
        FileWrite(iVar1, param_3, uVar2); // write message
        FileWrite(iVar1, "\n", 1);       // write newline
        DosClose(iVar1);          // close file
    }
}

/// ErrorReport @ 1000:4ef9 (FUN_1000_4ef9) — Error display with optional diagnostic log
///
/// Displays error via MessageBox or writes to diagnostic log file:
///   1. Finds last backslash in path (Memrchr, FUN_1000_127e)
///   2. If DAT_1150_45d6 (log file path) is set: writes diagnostic log
///   3. Otherwise: shows MessageBox
// ErrorReport @ 1000:4ef9 (FUN_1000_4ef9)
void __cdecl16far ErrorReport(undefined2 param_1, undefined2 param_2)
{
    // Either MessageBox or diagnostic file write depending on config
}

/// FatalError @ 1000:4f92 (FUN_1000_4f92) — Fatal error handler
///
/// Reports error then calls exit cleanup:
///   ErrorReport() - display/log the error
///   ExitAtexit() - run atexit handlers
// FatalError @ 1000:4f92 (FUN_1000_4f92)
void __cdecl16far FatalError(undefined2 param_1, undefined2 param_2,
                                  undefined2 param_3)
{
    ErrorReport(param_1, param_2);
    ExitAtexit(param_3);  // exit cleanup
}

/// StackCheck @ 1000:41cb (FUN_1000_41cb) — Stack overflow handler
///
/// Called at the START of nearly every OWL method. Checks if the stack
/// pointer is within valid bounds. On overflow:
///   - Reports "Runtime Error: Stack Overflow"
///   - Returns to error recovery point
///
/// This is Borland's stack-checking prologue. Every OWL method that
/// declares local variables calls this first.
// StackCheck @ 1000:41cb (FUN_1000_41cb)
uint __cdecl16far StackCheck(void)
{
    // Compare SP against stack limits at *(int*)0xa + 0x440
    // On overflow: FatalError("Runtime Error: Stack Overflow")
}

// ============================================================================
// SECTION 9: STRING LITERALS AND DATA REFERENCES
// ============================================================================

// Key string literals identified in segment 1150 (DGROUP):
//
// ERROR MESSAGES:
//   s_global_index_out_of_range_1150_11f3   - "Global index out of range"
//   s_Pure_virtual_function_called_1150_43f6 - "Pure virtual function called"
//   s_Runtime_Error__Stack_Overflow_1150_43d8 - "Runtime Error: Stack Overflow"
//   s_Out_of_memory_in__setargv0_1150_4476  - "Out of memory in _setargv0"
//   s_Failure_to_find_GlobalAlloc____i_1150_39aa - "Failure to find GlobalAlloc.."
//
// DDE/NETWORK:
//   s_System_1150_2d41                       - "System" (DDE topic name)
//   s_SVSyncMessages_1150_34ac               - "SVSyncMessages" (registered msg)
//   s_softvoice_1150_34bb                    - "softvoice" (INI section)
//   s_maxdelay_1150_34c5                     - "maxdelay" (INI key)
//   s___engine_ini_1150_34ce                 - "__engine_ini" (INI key)
//   s_SVOpenSpeech_20_1150_34f0              - "SVOpenSpeech_20" (DLL export)
//   s_SVTTS_dll_1150_34db                    - "SVTTS.dll"
//   s_SVTRAN_dll_1150_34e5                   - "SVTRAN.dll"
//
// SCRIPT/DLL:
//   s__SCRIPTMAIN_1150_12f1                  - "_SCRIPTMAIN" (DLL export name)
//   s_GetProcAddress_failed_1150_12fd        - "GetProcAddress failed"
//   s_LoadScript__LoadLibraryUsingPath_1150_12c8 - "LoadScript: LoadLibraryUsingPath"
//   s_UnMain_1150_1481                       - "UnMain" (DLL name)
//   s_UnMain_1150_2e96                       - "UnMain" (window reference)
//   s_attempt_to_use_script___s__havin_1150_1325 - "attempt to use script..."
//   s_script___s__has_no_play_function_1150_1415 - "script has no play function"
//
// UI RESOURCES:
//   s_Mac_Window_1150_3430                   - "Mac_Window" (OWL class name)
//   s_Untitled_1150_3444                     - "Untitled" (window title)
//   s_MenuBar_1150_344d                      - "MenuBar" (resource name)
//   s_MenuBarAccel_1150_2e89                 - "MenuBarAccel" (accelerator table)
//   s_WinMain_1150_2e81                      - "WinMain"
//   s_Debugger_called_1150_341e              - "Debugger called" (module handle)
//   s____Please_make_sure_that_the_CD_i_1150_2ebd - "...Please make sure that the CD..."
//   s__is_unable_to_access_the_file___1150_2e9d - "...is unable to access the file..."
//   s__requires_16_bit_sound__Your_sys_1150_2ef6 - "...requires 16-bit sound..."
//
// KERNEL32:
//   s_KERNEL_1150_393e                       - "KERNEL"
//   s_GlobalAlloc_1150_3945                  - "GlobalAlloc"
//   s_GlobalFree_1150_3951                   - "GlobalFree"
//   s_GlobalLock_1150_395c                   - "GlobalLock"
//   s_GlobalUnlock_1150_3967                 - "GlobalUnlock"
//   s_GlobalHandle_1150_3974                 - "GlobalHandle"
//
// SOUND/MOVIE:
//   s_qwPLAY__waveOutWrite_ERROR__hdr___1150_2022 - "qwPLAY: waveOutWrite ERROR"
//   s_waveOutPrepareHeader__line____d_c_1150_1fe6 - "waveOutPrepareHeader..."
//   s_CloseMoviSnd__gMovieSoundPlaying_1150_20e4 - "CloseMoviSnd..."
//   s_Borland_C_____Copyright_1995_Bor_1150_004b - "Borland C++ - Copyright 1995 Borland..."
//
// DATE/TIME FORMAT:
//   s__02d__02d__04d__2d__02d__02d__02_1150_45da - "%02d/%02d/%04d-%02d:%02d:%02d"
//
// CRT INTERNALS:
//   s_Too_many_open_files_1150_4075          - "Too many open files"
//   s_CDERR_INITIALIZATION_1150_3024         - "CDERR_INITIALIZATION"
//   s_String_reference_out_of_range_1150_4648 - "String reference out of range"
//   s_No_such_file_or_directory_1150_404c    - "No such file or directory"

// ============================================================================
// SECTION 10: FUNCTION INDEX (skeleton - all 1,248 functions)
// ============================================================================
//
// The following is a condensed index of ALL functions in UNLOCK.EXE.
// Functions annotated in detail above are marked with [DETAILED].
// Format: GHIDRA_ADDRESS | BORLAND_SIGNATURE_HINT | ONE_LINE_DESCRIPTION
//
// --- Segment 1000 (Borland CRT + RTL) ---
// 1000:0000 entry (FUN_1000_0000)          [DETAILED] Main entry point
// 1000:000c AltEntry (FUN_1000_000c)        Alternate entry (identical to entry)
// 1000:00f2 AtexitDispatch (FUN_1000_00f2)  Trivial: calls StaticDtor (atexit)
// 1000:0104 VtableStub104 (FUN_1000_0104)   Empty function (vtable placeholder)
// 1000:0105 VtableStub105 (FUN_1000_0105)   Empty function (vtable placeholder)
// 1000:0106 DosExit (FUN_1000_0106)         Exit handler: INT 21h + Exit (FUN_1000_4a0c)
// 1000:011b Noop11b (FUN_1000_011b)         Empty function
// 1000:011e StaticInit (FUN_1000_011e)      [DETAILED] Static initializer dispatcher (ascending)
// 1000:0162 StaticDtor (FUN_1000_0162)      [DETAILED] Static destructor dispatcher (descending)
// 1000:01a4 RangeCheck (FUN_1000_01a4)      Range check / validation helper
// 1000:025a TrimLeadingZeros (FUN_1000_025a) Leading zero trim helper (for printf)
// 1000:027e FloatFormat (FUN_1000_027e)     Float-to-string conversion (fcvt helper)
// 1000:0427 FloatThunkStub (FUN_1000_0427)  Empty function (float thunk target)
// 1000:042c FloatScan (FUN_1000_042c)       Float scanner (strtod helper)
// 1000:0747 FloatNoop (FUN_1000_0747)       Float no-op
// 1000:074f FpuStore (FUN_1000_074f)        FPU store helper (float/double)
// 1000:07ce FloatClassify (FUN_1000_07ce)   Float classification helper
// 1000:09ec BcdUnpack (FUN_1000_09ec)       BCD digit unpacking
// 1000:0a0a BcdToBinary (FUN_1000_0a0a)     BCD real to binary conversion
// 1000:0cff FpuExp (FUN_1000_0cff)          FPU exp() implementation
// 1000:0dd8 FpExceptClassify (FUN_1000_0dd8) FP exception classification (type 4/5)
// 1000:0e08 FpRound (FUN_1000_0e08)         FP rounding helper
// 1000:0e18 FpErrnoSet (FUN_1000_0e18)      FP error handler (sets errno)
// 1000:0ed4 FpPowCheck (FUN_1000_0ed4)      FP pow() overflow check + exp() fallback
// 1000:1112 FpRangeReduce (FUN_1000_1112)   FP range reduction for trig
// 1000:11dd FpRoundInt (FUN_1000_11dd)      FP round-to-int (fistp)
// 1000:120a MemcpyNear (FUN_1000_120a)      memcpy (near)
// 1000:1230 MemsetNear (FUN_1000_1230)      memset (near)
// 1000:1258 MemsetWrap (FUN_1000_1258)      memset wrapper
// 1000:127e Memrchr (FUN_1000_127e)         memrchr (reverse char search)
// 1000:12cc Strtok (FUN_1000_12cc)          strtok
// 1000:1398 Memcmp (FUN_1000_1398)          memcmp (near)
// 1000:13c2 MemcpyFar (FUN_1000_13c2)       memcpy (far, forward)
// 1000:13e8 MemsetFar (FUN_1000_13e8)       memset (far)
// 1000:1410 MemsetWrapDst (FUN_1000_1410)   memset wrapper, returns dst (tail-calls MemsetFar) [NAMED 2026-10-19; body at unlock_raw.c:1407; map fill_1000_1410 was hh16_1128_10c0.rs — wrong binary]
// 1000:1436 Memmove (FUN_1000_1436)         memmove (handles overlapping)
// 1000:148f MemmoveWrap (FUN_1000_148f)     memmove wrapper
// 1000:14b6 Strcat (FUN_1000_14b6)          strcat
// 1000:14f8 Strchr (FUN_1000_14f8)          strchr
// 1000:153a Strcmp (FUN_1000_153a)          strcmp
// 1000:156c Strcpy (FUN_1000_156c)          strcpy
// 1000:1598 Stricmp (FUN_1000_1598)         stricmp (case-insensitive compare)
// 1000:15dc Strlen (FUN_1000_15dc)          strlen
// 1000:1600 Strncpy (FUN_1000_1600)         strncpy
// 1000:1634 Strstr (FUN_1000_1634)          strstr
// 1000:16a2 GlobalResolve (FUN_1000_16a2)   [DETAILED] Global memory function resolver
// 1000:1767 GlobalAllocWrap (FUN_1000_1767) [DETAILED] GlobalAlloc wrapper
// 1000:178c GlobalFreeWrap (FUN_1000_178c)  [DETAILED] GlobalFree wrapper
// 1000:17ab GlobalLockWrap (FUN_1000_17ab)  [DETAILED] GlobalLock wrapper
// 1000:17ca GlobalUnlockWrap (FUN_1000_17ca) [DETAILED] GlobalUnlock wrapper
// 1000:17e9 GlobalHandleWrap (FUN_1000_17e9) [DETAILED] GlobalHandle wrapper
// 1000:1808 GlobalAllocLock (FUN_1000_1808) GlobalAlloc + Lock (allocate and lock)
// 1000:1827 SoundBufAlloc (FUN_1000_1827)   Allocate sound buffer
// 1000:185a WaveHdrAlloc (FUN_1000_185a)    Allocate wave header structure
// 1000:189a GlobalUnlockFree (FUN_1000_189a) GlobalUnlock + Free (unlock and free)
// 1000:18cd HeapInit (FUN_1000_18cd)        RTL heap initialization
// 1000:1994 SignalSetup (FUN_1000_1994)     CRT signal handler setup
// 1000:1a11 SignalDispatch (FUN_1000_1a11)  Signal dispatch
// 1000:1b2b Raise (FUN_1000_1b2b)           raise() signal implementation
// 1000:1c22 DosFileIo (FUN_1000_1c22)       INT 21h file I/O wrapper
// 1000:1c76 DosHandleCheck (FUN_1000_1c76)  INT 21h handle-count check (0/0xffff) [NAMED 2026-10-19; body at unlock_raw.c:2283]
// 1000:1cce DosCountIntr (FUN_1000_1cce)    INT 21h byte query, stores count+1 [NAMED 2026-10-19; body at unlock_raw.c:2308]
// 1000:1ce6 DosByteIntr (FUN_1000_1ce6)     INT 21h byte query [NAMED 2026-10-19; body at unlock_raw.c:2325]
// 1000:1e7c ErrnoSet (FUN_1000_1e7c)        errno setter
// 1000:1e9a ErrnoSetRet (FUN_1000_1e9a)     errno setter with return
// 1000:1ed8 FileOpenHelper (FUN_1000_1ed8)  File I/O open helper
// 1000:1eec FileCloseHelper (FUN_1000_1eec) File I/O close helper
// 1000:1f04 FileSeekHelper (FUN_1000_1f04)  File I/O lseek helper
// 1000:1f52 StartupWrap (FUN_1000_1f52)     Trivial wrapper: calls CrtStartup [NAMED 2026-10-19; body at unlock_raw.c:2446]
// 1000:1f66 StackArgsAdjust (FUN_1000_1f66) varargs stack-arg cleanup (2/4 bytes) [NAMED 2026-10-19; body at unlock_raw.c:2458]
// 1000:1f81 CrtStartup (FUN_1000_1f81)      CRT startup main body (jumptable) [NAMED 2026-10-19; body at unlock_raw.c:2477]
// 1000:2452 PrintfFloatArg (FUN_1000_2452)  printf float argument fetch
// 1000:2459 StoreAsciiDigits (FUN_1000_2459) printf helper: store digit run as ASCII [NAMED 2026-10-19; body at unlock_raw.c:2854]
// 1000:2462 StoreAsciiDigit (FUN_1000_2462) printf helper: store digit pair as ASCII [NAMED 2026-10-19; body at unlock_raw.c:2885]
// 1000:246a VsprintfCore (FUN_1000_246a)    vsprintf core
// 1000:2484 SprintfPad (FUN_1000_2484)      sprintf padding helper
// 1000:2491 SprintfPadChar (FUN_1000_2491)  sprintf padding char output
// 1000:249a SprintfFlush (FUN_1000_249a)    sprintf buffer flush
// 1000:24ce SprintfCore (FUN_1000_24ce)     Full sprintf/vfprintf implementation
// 1000:292c Fflush (FUN_1000_292c)          File buffer flush (fflush helper)
// 1000:2a5a FflushAll (FUN_1000_2a5a)       Flush all open file streams
// 1000:2b38 FileLineCount (FUN_1000_2b38)   File buffer line count
// 1000:2db4 Fputc (FUN_1000_2db4)           fputc implementation
// 1000:2dd8 FwriteByte (FUN_1000_2dd8)      fwrite byte implementation
// 1000:2f82 FwriteBlock (FUN_1000_2f82)     fwrite block implementation
// 1000:32f7 Sprintf (FUN_1000_32f7)         sprintf entry point
// 1000:3344 ScanGetc (FUN_1000_3344)        sscanf get-char helper
// 1000:336e ScanUngetc (FUN_1000_336e)      sscanf unget-char helper
// 1000:33cc Fprintf (FUN_1000_33cc)         fprintf with text conversion
// 1000:357a DosOpen (FUN_1000_357a)         File open (via INT 21h)
// 1000:359e DosClose (FUN_1000_359e)        File close
// 1000:35d6 DosWrite (FUN_1000_35d6)        File write (via INT 21h)
// 1000:35f5 DosSeek (FUN_1000_35f5)         File seek (via INT 21h)
// 1000:360b FileOpen (FUN_1000_360b)        Full file open with mode handling
// 1000:379a FileHandleSetup (FUN_1000_379a) File handle setup (INT 21h)
// 1000:3808 FileWrite (FUN_1000_3808)       File write with error handling
// 1000:3890 FileRead (FUN_1000_3890)        File read (via INT 21h)
// 1000:392a ToLower (FUN_1000_392a)         tolower helper
// 1000:395c Mul16 (FUN_1000_395c)           16-bit multiply
// 1000:397d Div32 (FUN_1000_397d)           32-bit division (software)
// 1000:3a42 Mul32 (FUN_1000_3a42)           32-bit multiply helper
// 1000:3a9a Itoa (FUN_1000_3a9a)            Integer to ASCII conversion (itoa)
// 1000:3b1a ItoaDec (FUN_1000_3b1a)         itoa (decimal, lowercase)
// 1000:3b3a CtypeBoundary (FUN_1000_3b3a)   Empty (ctype table boundary)
// 1000:3b69 Strtol (FUN_1000_3b69)          strtol implementation (string to long)
// 1000:3e26 FloatFormatThunk (thunk_FUN_1000_027e) [DETAILED] Float format thunk
// 1000:3e2a FloatScanThunk (thunk_FUN_1000_042c) [DETAILED] Float scan thunk
// 1000:3e2e FpuStoreThunk (thunk_FUN_1000_074f) [DETAILED] Float store thunk
// 1000:3e32 FloatNoopThunk (thunk_FUN_1000_0747) [DETAILED] Float no-op thunk
// 1000:40be HeapFree (FUN_1000_40be)        Heap deallocation
// 1000:40d8 HeapFreeWrap (FUN_1000_40d8)    Heap deallocation wrapper
// 1000:4134 HeapPoolRelease (FUN_1000_4134) Heap cleanup (release pool)
// 1000:415e HeapAlloc (FUN_1000_415e)       Heap allocation with retry
// 1000:41b4 HeapAllocWrap (FUN_1000_41b4)   Heap allocation wrapper
// 1000:41cb StackCheck (FUN_1000_41cb)      [DETAILED] Stack overflow check
// 1000:41fe HeapPtrFromDi (FUN_1000_41fe)   Heap pointer from DI
// 1000:4263 HeapNew (FUN_1000_4263)         Heap allocation (new/delete)
// 1000:43f5 HeapFreeBlock (FUN_1000_43f5)   Heap free block management
// 1000:445d HeapBlockSize (FUN_1000_445d)   Heap block size query
// 1000:4473..1000:4fb4                Additional CRT heap/arg/init functions
// 1000:5344 GetDate (FUN_1000_5344)         Get system date (INT 21h/AH=2A)
// 1000:535d GetTime (FUN_1000_535d)         Get system time (INT 21h/AH=2C)
//
// --- Segment 1018 (OWL Object module) ---
// 1018:06ff OwlBoolGet (FUN_1018_06ff)          OWL object boolean getter
// 1018:0e30 OwlWordGet (FUN_1018_0e30)          OWL object word getter
// 1018:0e48 OwlWordSet (FUN_1018_0e48)          OWL object word setter
// 1018:11a4 OwlStringCompare (FUN_1018_11a4)    OWL string comparison
// 1018:11f7 OwlWindowListEnum (FUN_1018_11f7)   OWL window list enumeration
//
// --- Segment 1050 (OWL diagnostics) ---
// 1050:19ba OwlErrorDisplay (FUN_1050_19ba)     OWL error message display
//
// --- Segment 1080 (OWL base classes) ---
// 1080:00c0 OwlObjectCtor (FUN_1080_00c0)       OWL object construction
// 1080:0b10 OwlLoadLibrary (FUN_1080_0b10)      DLL load with path search
//
// --- Segment 1088 (OWL component) ---
// 1088:0091 OwlCleanup (FUN_1088_0091)          OWL cleanup helper
//
// --- Segment 1090 (OWL module table) ---
// 1090:0000 OwlModuleRegister (FUN_1090_0000)   OWL module registration
// 1090:003a OwlModuleUnregister (FUN_1090_003a) OWL module deregistration
//
// --- Segment 1098 (OWL callback) ---
// 1098:1a01 OwlCallbackDispatch (FUN_1098_1a01) OWL callback dispatch
//
// --- Segment 10a0 (OWL window base) ---
// 10a0:02f5 OwlWindowDispatch (FUN_10a0_02f5)   OWL window message dispatch
// 10a0:14ec OpenResourceFile (FUN_10a0_14ec)    Open main resource file
//
// --- Segment 10a8 (OWL frame window) ---
// 10a8:0080 OwlAppInit (FUN_10a8_0080)          OWL application init
// 10a8:014e OwlFrameInit (FUN_10a8_014e)        OWL frame window init
// 10a8:04ae OwlResourceLoad (FUN_10a8_04ae)     OWL resource loading
// 10a8:0c53 InitMenu (FUN_10a8_0c53)            Menu initialization
//
// --- Segment 10b0 (OWL script loading) ---
// 10b0:0321 LoadLibraryUsingPath (FUN_10b0_0321) [DETAILED] DLL load with path search
// 10b0:0373 GetScriptMain (FUN_10b0_0373)       [DETAILED] Get _SCRIPTMAIN entry point
// 10b0:03bd ScriptInit (FUN_10b0_03bd)          Script object initialization
// 10b0:0401 ScriptPlay (FUN_10b0_0401)          Script play function dispatch
//
// --- Segment 10c0 (OWL DDE client conv) ---
// 10c0:0ede DdeClientConnect (FUN_10c0_0ede)    DDE client connection setup
// 10c0:0f32 OwlMainWindowCreate (FUN_10c0_0f32) OWL main window creation
//
// --- Segment 10d0 (OWL region) ---
// 10d0:0772 RegionOffset (FUN_10d0_0772)        Region offset operation
//
// --- Segment 10e0 (OWL sound system) ---
// 10e0:08ae SoundCheck (FUN_10e0_08ae)          Sound capability check
// 10e0:0cc1 SoundFlush (FUN_10e0_0cc1)          Sound system flush
//
// --- Segment 1110 (OWL DDE application module) ---
// 1110:0000 ShowError (FUN_1110_0000)           [DETAILED] Formatted error MessageBox
// 1110:00d7 DdeClientConv (FUN_1110_00d7)       [DETAILED] DDE client conversation setup
// 1110:013f _DDECALLBACK (FUN_1110_013f)        [DETAILED] DDEML callback function
// 1110:0265 DdeClientInit (FUN_1110_0265)       [DETAILED] DDE client initialization
// 1110:02fe DdeClientCleanup (FUN_1110_02fe)    [DETAILED] DDE client cleanup
// 1110:0362 DdeConnect (FUN_1110_0362)          [DETAILED] DDE connect/execute
// 1110:041b DdeTransact (FUN_1110_041b)         [DETAILED] DDE transaction
// 1110:04d9 CheckPrevInstance (FUN_1110_04d9)   [DETAILED] Previous instance check
// 1110:051f GetModulePath (FUN_1110_051f)       [DETAILED] Module filename resolver
// 1110:05ae OwlWinMain (FUN_1110_05ae)          [DETAILED] OWL WinMain (main app loop)
// 1110:072c Noop72c (FUN_1110_072c)             Empty function
// 1110:0741 MessageLoop (FUN_1110_0741)         OWL message loop (GetMessage/DispatchMessage)
// 1110:1354 OwlTimerDispatch (FUN_1110_1354)    OWL timer/message dispatch
// 1110:15bf OwlCleanupCall (FUN_1110_15bf)      OWL cleanup call
// 1110:189d OwlInstanceGet (FUN_1110_189d)      OWL instance data getter
//
// --- Segment 1118 (OWL DDE data) ---
// 1118:00d6 DdeDataCreate (FUN_1118_00d6)       DDE data handle creation
// 1118:0cfe DdeRegionOp (FUN_1118_0cfe)         DDE region operation
//
// --- Segment 1120 (OWL registration dialog?) ---
// 1120:0000 OwlRegCheck (FUN_1120_0000)         OWL registration/setup check
//
// --- Segment 1128 (OWL window class) ---
// 1128:00ac OwlWindowPaint (FUN_1128_00ac)      OWL window paint/dispatch
// 1128:01a7 OwlWindowShow (FUN_1128_01a7)       OWL window show
// 1128:0432 OwlWindowMove (FUN_1128_0432)       OWL window move
// 1128:0470 OwlWindowRegionOffset (FUN_1128_0470) OWL window region offset
// 1128:04d4 OwlWindowGeomSet (FUN_1128_04d4)    OWL window geometry set
// 1128:078b OwlWindowRegionQuery (FUN_1128_078b) OWL window region query
// 1128:07be OwlClassRegister (FUN_1128_07be)    [DETAILED] Window class registration
// 1128:0841 OwlRectAdjust (FUN_1128_0841)       [DETAILED] Window rect adjustment
// 1128:0987 OwlWindowCreate (FUN_1128_0987)     [DETAILED] Main window creation
// 1128:09da OwlWindowSetId (FUN_1128_09da)      OWL window ID set
// 1128:0a19 OwlWindowDefaultRect (FUN_1128_0a19) OWL window default rect
// 1128:0a58 OwlWindowSetStyle (FUN_1128_0a58)   OWL window style set
// 1128:0f1d OwlWindowStoreHandle (FUN_1128_0f1d) OWL window handle store
//
// --- Segment 1130 (Speech/Movie subsystem) ---
// 1130:0000 SpeechError (FUN_1130_0000)         Speech error display (MessageBox)
// 1130:0079 SpeechStart (FUN_1130_0079)         Speech engine start (map candidate stop_speech was MAIN16 speech.rs — wrong binary, census role kept)
// 1130:00aa SpeechProcResolve (FUN_1130_00aa)   [DETAILED] Speech proc resolver
// 1130:020e SpeechInit (FUN_1130_020e)          [DETAILED] Speech DLL init
//
// --- Segment 1138 (Borland RTL init) ---
// 1138:0363 RtlExcInit (FUN_1138_0363)          RTL exception handling init
//
// --- Segment 1208 (Win16 API import stubs) ---
// All functions in this segment are NE import thunks (halt_baddata = far jmp).
// They resolve to USER.EXE, KERNEL.EXE, GDI.EXE, and other Win16 DLLs.
// Examples: GLOBALALLOC, GLOBALFREE, MESSAGEBOX, SENDMESSAGE, POSTMESSAGE,
// LOADLIBRARY, GETPROCADDRESS, CREATEWINDOW, REGISTERCLASS, etc.
// These are NOT real functions - they're jump table entries that Ghidra
// couldn't fully resolve. The actual implementation is in the Windows kernel.
