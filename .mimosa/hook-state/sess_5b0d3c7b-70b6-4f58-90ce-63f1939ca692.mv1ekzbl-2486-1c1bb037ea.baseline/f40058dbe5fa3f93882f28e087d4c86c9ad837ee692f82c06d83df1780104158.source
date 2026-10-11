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
///   1. entry() -> Borland CRT init -> INITTASK/INITAPP
///   2. FUN_1110_05ae() -> OWL WinMain: message queue, accelerators
///   3. FUN_1110_0265() -> DDEML initialization (DdeInitialize)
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
/// - FUN_1000_41cb() is called at the start of nearly every OWL method.
///   It's the stack-check/exception-handling prologue (stack overflow guard).
/// - thunk_FUN_* functions at segment boundaries are indirect-call wrappers
///   used for cross-segment far calls in the NE format.
/// - LOCK()/UNLOCK() macros appear in printf's float formatting (FUN_1000_24ce)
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
///   6. Run static initializers (FUN_1000_011e)
///   7. Call OWL WinMain (FUN_1110_05ae)
///   8. Run static destructors (FUN_1000_0162)
///
/// Note: FUN_1000_000c at 1000:000c is an identical copy (alternate entry?)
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
    FUN_1138_0363(0);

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
            FUN_1000_011e();

            // *** CALL OWL WINMAIN ***
            // Passes: hInstance, hPrevInstance, cmdLine, cmdShow
            uVar5 = FUN_1110_05ae(DAT_1150_0040, DAT_1150_003e,
                                   DAT_1150_0038, DAT_1150_003c, DAT_1150_003a);

            // If not exiting via atexit, invoke exit handler
            if (DAT_1150_0049 == 0) {
                FUN_1000_4a0c(uVar5);
            }

            // Run atexit()/static destructor chain
            FUN_1000_4a21();

            // Run low-priority finalization callbacks
            FUN_1000_0162(0x46aa, 0x467a);
            return;
        }
    }

    // Failure path: exit code 0xFF, terminate via INT 21h
    FUN_1000_4a0c(0xff, pcVar9);
    pcVar2 = (code *)swi(0x21);
    (*pcVar2)();
    return;
}

// ============================================================================
// SECTION 2: OWL APPLICATION INITIALIZATION (WinMain equivalent)
// ============================================================================

/// OWL WinMain implementation (FUN_1110_05ae @ 1110:05ae)
///
/// This is the REAL application entry point after CRT init. It:
///   1. Determines the EXE path via GETMODULEFILENAME
///   2. Checks for previous instance (single-instance enforcement)
///   3. Sets up the message queue (SETMESSAGEQUEUE, tries down to size 8)
///   4. Initializes OWL application object
///   5. Installs FPE (floating point exception) signal handler
///   6. Loads accelerators (MenuBarAccel resource)
///   7. Initializes DDE client (FUN_1110_0265)
///   8. Loads UnMain16.DLL ("UnMain" string at 0x8134)
///   9. Creates main window (FUN_1128_07be -> REGISTERCLASS + CREATEWINDOW)
///  10. Enters OWL message loop (FUN_1110_0741)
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
///   - CD-ROM access failure -> FUN_1110_0000 (formatted MessageBox)
///   - 16-bit sound requirement -> FUN_1110_0000
///
/// Returns: message loop exit code
undefined2 __stdcall16far FUN_1110_05ae(void)
{
    // ... see raw decompilation at line 36432 for full body ...
    // Key sequence:
    //   FUN_1110_051f()          - get module filename (EXE path)
    //   FUN_1110_04d9()          - check for previous instance
    //   SETMESSAGEQUEUE(64..8)   - allocate message queue, retry down
    //   FUN_1000_4b6f()          - install FPE handler
    //   LOADACCELERATORS(...)    - load MenuBarAccel
    //   FUN_10a8_0080()          - OWL app init
    //   FUN_1000_1600("UnMain")  - construct DLL path
    //   FUN_1110_0362()          - DDE client connect
    //   FUN_1110_041b()          - DDE transaction
    //   FUN_10a8_014e()          - OWL frame window init
    //   FUN_1120_0000()          - additional OWL setup
    //   FUN_10a0_14ec()          - open main resource/data file
    //   FUN_10e0_08ae()          - sound system check
    //   FUN_1128_07be()          - register class + create window
    //   FUN_10c0_0f32()          - OWL main window init
    //   FUN_1110_0741()          - ENTER MESSAGE LOOP
    return 0;
}

// ============================================================================
// SECTION 3: DDE CLIENT IMPLEMENTATION
// ============================================================================

/// DDEML Callback function (@DDECALLBACK @ 1110:013f)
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
///   FUN_1000_1634 = strstr (string search in DDE data)
///   FUN_1000_156c = strcpy (copy DDE response)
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
    //       FUN_1000_1634(); // strstr
    //       FUN_1000_156c(); // strcpy
    //   }
    //   if (wType == 0x80C2) return 0;                    // XTYP_UNREGISTER
    return 0;
}

/// DDE client initialization (FUN_1110_0265 @ 1110:0265)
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
void __cdecl16far FUN_1110_0265(void)
{
    // ... see raw decompilation at line 36034 for full body ...
}

/// DDE client cleanup (FUN_1110_02fe @ 1110:02fe)
///
/// Disconnects DDE client:
///   1. DdeFreeStringHandle (Ordinal_22) for service name (0x812c)
///   2. DdeFreeStringHandle for topic (0x8130)
///   3. DdeUninitialize (Ordinal_3) with instance handle
///   4. Clears instance handle at 0x8128
void __cdecl16far FUN_1110_02fe(void)
{
    // ... see raw decompilation at line 36117 for full body ...
}

/// DDE connect/execute transaction (FUN_1110_0362 @ 1110:0362)
///
/// Initiates DDE conversation:
///   1. Calls FUN_1110_0000 (formatted message display) on failure
///   2. Establishes DDE connection to server
///   3. Sends DDE execute transaction
///
/// Returns: success flag (nonzero = connected)
undefined2 __cdecl16far FUN_1110_0362(void)
{
    // ... see raw decompilation at line 36154 for full body ...
}

/// DDE transaction with server (FUN_1110_041b @ 1110:041b)
///
/// Performs DDE request/execute after connection established.
/// Returns success code.
int __cdecl16far FUN_1110_041b(void)
{
    // ... see raw decompilation at line 36264 for full body ...
}

/// DDE previous instance check (FUN_1110_04d9 @ 1110:04d9)
///
/// Checks if another instance of UNLOCK.EXE is already running.
/// If so, brings the existing window to front and returns true.
///
/// Uses: BRINGWINDOWTOTOP, SETACTIVEWINDOW
bool __cdecl16far FUN_1110_04d9(void)
{
    // ... see raw decompilation at line 36337 for full body ...
}

/// Module filename resolver (FUN_1110_051f @ 1110:051f)
///
/// Gets the full path of UNLOCK.EXE via GETMODULEFILENAME,
/// then strips the filename to get the directory path.
/// Appends the window class name for later use.
void __cdecl16far FUN_1110_051f(void)
{
    // ... see raw decompilation at line 36396 for full body ...
}

/// Formatted error display (FUN_1110_0000 @ 1110:0000)
///
/// Displays a MessageBox with up to 5 format string arguments.
/// Each non-NULL parameter is concatenated via strcpy (FUN_1000_14b6).
/// This is the OWL message display function for DDE errors.
void __cdecl16far FUN_1110_0000(long param_1, long param_2, long param_3,
                                 long param_4, long param_5)
{
    // Concatenate all non-NULL string parameters, then MessageBox
    FUN_1000_156c();       // strcpy base message
    if (param_1 != 0) FUN_1000_14b6();  // strcat param 1
    if (param_2 != 0) FUN_1000_14b6();  // strcat param 2
    if (param_3 != 0) FUN_1000_14b6();  // strcat param 3
    if (param_4 != 0) FUN_1000_14b6();  // strcat param 4
    if (param_5 != 0) FUN_1000_14b6();  // strcat param 5
    FUN_1000_14b6();       // strcat final piece
    MESSAGEBOX();
}

/// DDE client conversation setup (FUN_1110_00d7 @ 1110:00d7)
///
/// Creates DDE client conversation object:
///   1. If hConv != 0, initiates connection via FUN_10c0_0ede
///   2. Sets up DDEML string handles
///   3. Creates OWL TDdeClientConv object (FUN_1118_00d6)
///   4. Associates with OWL window (FUN_1080_00c0)
void __cdecl16far FUN_1110_00d7(void)
{
    // ... see raw decompilation at line 35848 for full body ...
}

// ============================================================================
// SECTION 4: OWL WINDOW MANAGEMENT
// ============================================================================

/// OWL window class registration (FUN_1128_07be @ 1128:07be)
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
void __cdecl16far FUN_1128_07be(undefined2 param_1, int param_2,
                                  undefined4 param_3)
{
    // ... see raw decompilation at line 41035 for full body ...
}

/// OWL window creation (FUN_1128_0987 @ 1128:0987)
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
void __cdecl16far FUN_1128_0987(undefined2 *param_1, undefined2 param_2,
                                  undefined2 param_3)
{
    // CREATEWINDOW(class, title, style, x, y, w, h, parent, menu, instance, params)
    // class = "Mac_Window", title = "Untitled"
}

/// OWL window geometry adjustment (FUN_1128_0841 @ 1128:0841)
///
/// Adjusts window rect based on style flags (like AdjustWindowRect):
///   - Uses GETSYSTEMMETRICS for border, caption, menu heights
///   - Handles WS_OVERLAPPED, WS_BORDER, WS_THICKFRAME, etc.
void __cdecl16far FUN_1128_0841(ulong param_1, char param_2, int *param_3)
{
    // ... see raw decompilation at line 41075 for full body ...
}

// ============================================================================
// SECTION 5: SCRIPT LOADING AND DLL COMMUNICATION
// ============================================================================

/// Load DLL and get _SCRIPTMAIN entry point (FUN_10b0_0373 @ 10b0:0373)
///
/// After loading a script DLL, resolves its main entry point:
///   1. GETPROCADDRESS(hModule, "_SCRIPTMAIN") - the exported play function
///   2. On failure: reports "GetProcAddress failed" via OWL error handler
///      (FUN_1050_19ba)
///
/// The _SCRIPTMAIN function is the callback that MAIN16.DLL or script DLLs
/// export for executing game scripts.
///
/// Returns: function pointer (0 on failure)
undefined2 __cdecl16far FUN_10b0_0373(void)
{
    long lVar1;
    lVar1 = GETPROCADDRESS(0x1000, (char *)s__SCRIPTMAIN_1150_12f1, unaff_SS);
    if (lVar1 == 0) {
        FUN_1050_19ba((char *)s_GetProcAddress_failed_1150_12fd);
    }
    return (int)lVar1;
}

/// DLL loading with path search (FUN_10b0_0321 @ 10b0:0321)
///
/// Loads a DLL using OWL's LoadLibraryUsingPath mechanism.
/// On failure: reports via FUN_1050_19ba with s_LoadScript__LoadLibraryUsingPath
undefined2 __cdecl16far FUN_10b0_0321(undefined2 param_1, undefined2 param_2)
{
    uVar1 = FUN_1080_0b10(param_1, param_2, 1, &stack0xfff8);
    if (CONCAT22(unaff_SI, unaff_SS) != 0) {
        FUN_1050_19ba((char *)s_LoadScript__LoadLibraryUsingPath_1150_12c8);
        return 0;
    }
    return uVar1;
}

/// Speech DLL initialization (FUN_1130_020e @ 1130:020e)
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
undefined2 __cdecl16far FUN_1130_020e(void)
{
    // ... see raw decompilation at line 42191 for full body ...
}

/// Speech proc resolver (FUN_1130_00aa @ 1130:00aa)
///
/// Attempts multiple GetProcAddress lookups to find speech functions:
///   Tries multiple module/function name combinations before giving up.
///   On failure: MessageBox "Speech initialization failed" and increments
///   error counter at 0x346c.
undefined2 __cdecl16far FUN_1130_00aa(undefined2 param_1, undefined2 param_2)
{
    // ... see raw decompilation at line 42113 for full body ...
}

// ============================================================================
// SECTION 6: BORLAND RTL (C RUNTIME LIBRARY) FUNCTIONS
// ============================================================================

/// Static initializer dispatcher (FUN_1000_011e @ 1000:011e)
///
/// Executes static constructors in ascending priority order.
/// Borland stores initializers as: {priority_byte, seg_flag, far_ptr}
/// entries in a table. This scans lowest-priority-first and calls each.
///
/// If seg_flag == 0: call as far (CS = 0x1000)
/// If seg_flag != 0: call with current CS
void __cdecl16near FUN_1000_011e(void)
{
    // Scans initializer table in ascending priority order
    // Each entry: [1 byte priority] [1 byte seg_flag] [4 bytes far ptr]
    // Marks executed entries with 0xFF to prevent re-execution
}

/// Static destructor dispatcher (FUN_1000_0162 @ 1000:0162)
///
/// Same as FUN_1000_011e but runs in DESCENDING priority order.
/// Called during application shutdown to run atexit() handlers.
void __cdecl16near FUN_1000_0162(void)
{
    // Same pattern as _011e but scans highest-priority-first
}

/// Global memory function resolver (FUN_1000_16a2 @ 1000:16a2)
///
/// Lazily resolves KERNEL Global* API function pointers:
///   - GETMODULEHANDLE("KERNEL")
///   - GETPROCADDRESS for: GlobalAlloc, GlobalFree, GlobalLock,
///                         GlobalUnlock, GlobalHandle
///   - Stored at DAT_1150_84fe..DAT_1150_8510
///   - On failure: reports error and stores NULL
void __cdecl16far FUN_1000_16a2(void)
{
    // Resolves GlobalAlloc/Free/Lock/Unlock/Handle from KERNEL module
    // All 5 must succeed or it reports a fatal error
}

// Global memory wrappers - all lazy-resolve via FUN_1000_16a2:

/// GlobalAlloc wrapper (FUN_1000_1767)
void __cdecl16far GlobalAlloc_wrapper(void) {
    if (!DAT_1150_84fe) FUN_1000_16a2();
    (*DAT_1150_84fe)();  // GlobalAlloc
}

/// GlobalFree wrapper (FUN_1000_178c)
void __cdecl16far GlobalFree_wrapper(void) {
    if (!DAT_1150_8502) FUN_1000_16a2();
    (*DAT_1150_8502)();  // GlobalFree
}

/// GlobalLock wrapper (FUN_1000_17ab)
void __cdecl16far GlobalLock_wrapper(void) {
    if (!DAT_1150_8506) FUN_1000_16a2();
    (*DAT_1150_8506)();  // GlobalLock
}

/// GlobalUnlock wrapper (FUN_1000_17ca)
void __cdecl16far GlobalUnlock_wrapper(void) {
    if (!DAT_1150_850a) FUN_1000_16a2();
    (*DAT_1150_850a)();  // GlobalUnlock
}

/// GlobalHandle wrapper (FUN_1000_17e9)
void __cdecl16far GlobalHandle_wrapper(void) {
    if (!DAT_1150_850e) FUN_1000_16a2();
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

/// Float-to-ASCII formatting thunk (thunk_FUN_1000_027e @ 1000:3e26)
/// Delegates to: DAT_1150_466a -> fcvt/ecvt float conversion
void thunk_FUN_1000_027e(void) {
    (*DAT_1150_466a)();  // Indirect call to float formatting
}

/// Float scanning thunk (thunk_FUN_1000_042c @ 1000:3e2a)
/// Delegates to: DAT_1150_466e -> float parsing (strtod helper)
void __cdecl16near thunk_FUN_1000_042c(void) {
    (*DAT_1150_466e)();
}

/// Float store thunk (thunk_FUN_1000_074f @ 1000:3e2e)
/// Delegates to: DAT_1150_4670 -> FPU store operation
void __cdecl16near thunk_FUN_1000_074f(void) {
    (*DAT_1150_4670)();
}

/// Float no-op thunk (thunk_FUN_1000_0747 @ 1000:3e32)
/// Delegates to: DAT_1150_4672
void __cdecl16near thunk_FUN_1000_0747(void) {
    (*DAT_1150_4672)();
}

// ============================================================================
// SECTION 8: ERROR REPORTING AND DIAGNOSTICS
// ============================================================================

/// Date/time formatter (FUN_1000_4daa @ 1000:4daa)
///
/// Formats current date/time for error messages:
///   s__02d__02d__04d__2d__02d__02d__02 -> "%02d/%02d/%04d-%02d:%02d:%02d"
/// Writes to DGROUP:0x85a2
undefined2 __cdecl16far FUN_1000_4daa(void)
{
    FUN_1000_5344(&local_a);  // get date
    FUN_1000_535d(&local_6);  // get time
    FUN_1000_32f7(0x85a2, 0x1150,
                   "%02d/%02d/%04d-%02d:%02d:%02d",
                   year, month, day, hour, min, sec);
    return 0x85a2;
}

/// Diagnostic file writer (FUN_1000_4e0c @ 1000:4e0c)
///
/// Opens diagnostic file, writes timestamp + message, closes.
/// Uses low-level file I/O: FUN_1000_360b (open), FUN_1000_3808 (write),
/// FUN_1000_359e (close).
void __cdecl16far FUN_1000_4e0c(undefined2 param_1, undefined2 param_2,
                                  undefined2 param_3, undefined2 param_4)
{
    iVar1 = FUN_1000_360b(param_1, param_2, 0x4944, 0x180);  // open file
    if (iVar1 != -1) {
        uVar2 = FUN_1000_4daa();       // get timestamp
        FUN_1000_1f04(iVar1, 0, 0, 2); // seek to end
        uVar3 = FUN_1000_15dc(uVar2);  // strlen
        FUN_1000_3808(iVar1, uVar2, uVar3); // write timestamp
        uVar2 = FUN_1000_15dc(param_3);
        FUN_1000_3808(iVar1, param_3, uVar2); // write message
        FUN_1000_3808(iVar1, "\n", 1);       // write newline
        FUN_1000_359e(iVar1);          // close file
    }
}

/// Error display with optional diagnostic log (FUN_1000_4ef9 @ 1000:4ef9)
///
/// Displays error via MessageBox or writes to diagnostic log file:
///   1. Finds last backslash in path (FUN_1000_127e)
///   2. If DAT_1150_45d6 (log file path) is set: writes diagnostic log
///   3. Otherwise: shows MessageBox
void __cdecl16far FUN_1000_4ef9(undefined2 param_1, undefined2 param_2)
{
    // Either MessageBox or diagnostic file write depending on config
}

/// Fatal error handler (FUN_1000_4f92 @ 1000:4f92)
///
/// Reports error then calls exit cleanup:
///   FUN_1000_4ef9() - display/log the error
///   FUN_1000_4a21() - run atexit handlers
void __cdecl16far FUN_1000_4f92(undefined2 param_1, undefined2 param_2,
                                  undefined2 param_3)
{
    FUN_1000_4ef9(param_1, param_2);
    FUN_1000_4a21(param_3);  // exit cleanup
}

/// Stack overflow handler (FUN_1000_41cb @ 1000:41cb)
///
/// Called at the START of nearly every OWL method. Checks if the stack
/// pointer is within valid bounds. On overflow:
///   - Reports "Runtime Error: Stack Overflow"
///   - Returns to error recovery point
///
/// This is Borland's stack-checking prologue. Every OWL method that
/// declares local variables calls this first.
uint __cdecl16far FUN_1000_41cb(void)
{
    // Compare SP against stack limits at *(int*)0xa + 0x440
    // On overflow: FUN_1000_4f92("Runtime Error: Stack Overflow")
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
// 1000:0000 entry()                    [DETAILED] Main entry point
// 1000:000c FUN_1000_000c()           Alternate entry (identical to entry)
// 1000:00f2 FUN_1000_00f2()           Trivial: calls FUN_1000_0162 (atexit)
// 1000:0104 FUN_1000_0104()           Empty function (vtable placeholder)
// 1000:0105 FUN_1000_0105()           Empty function (vtable placeholder)
// 1000:0106 FUN_1000_0106()           Exit handler: INT 21h + FUN_1000_4a0c
// 1000:011b FUN_1000_011b()           Empty function
// 1000:011e FUN_1000_011e()           [DETAILED] Static initializer dispatcher (ascending)
// 1000:0162 FUN_1000_0162()           [DETAILED] Static destructor dispatcher (descending)
// 1000:01a4 FUN_1000_01a4()           Range check / validation helper
// 1000:025a FUN_1000_025a()           Leading zero trim helper (for printf)
// 1000:027e FUN_1000_027e()           Float-to-string conversion (fcvt helper)
// 1000:0427 FUN_1000_0427()           Empty function (float thunk target)
// 1000:042c FUN_1000_042c()           Float scanner (strtod helper)
// 1000:0747 FUN_1000_0747()           Float no-op
// 1000:074f FUN_1000_074f()           FPU store helper (float/double)
// 1000:07ce FUN_1000_07ce()           Float classification helper
// 1000:09ec FUN_1000_09ec()           BCD digit unpacking
// 1000:0a0a FUN_1000_0a0a()           BCD real to binary conversion
// 1000:0cff FUN_1000_0cff()           FPU exp() implementation
// 1000:0dd8 FUN_1000_0dd8()           FP exception classification (type 4/5)
// 1000:0e08 FUN_1000_0e08()           FP rounding helper
// 1000:0e18 FUN_1000_0e18()           FP error handler (sets errno)
// 1000:0ed4 FUN_1000_0ed4()           FP pow() overflow check + exp() fallback
// 1000:1112 FUN_1000_1112()           FP range reduction for trig
// 1000:11dd FUN_1000_11dd()           FP round-to-int (fistp)
// 1000:120a FUN_1000_120a()           memcpy (near)
// 1000:1230 FUN_1000_1230()           memset (near)
// 1000:1258 FUN_1000_1258()           memset wrapper
// 1000:127e FUN_1000_127e()           memrchr (reverse char search)
// 1000:12cc FUN_1000_12cc()           strtok
// 1000:1398 FUN_1000_1398()           memcmp (near)
// 1000:13c2 FUN_1000_13c2()           memcpy (far, forward)
// 1000:13e8 FUN_1000_13e8()           memset (far)
// 1000:1410 FUN_1000_1410()           memset wrapper
// 1000:1436 FUN_1000_1436()           memmove (handles overlapping)
// 1000:148f FUN_1000_148f()           memmove wrapper
// 1000:14b6 FUN_1000_14b6()           strcat
// 1000:14f8 FUN_1000_14f8()           strchr
// 1000:153a FUN_1000_153a()           strcmp
// 1000:156c FUN_1000_156c()           strcpy
// 1000:1598 FUN_1000_1598()           stricmp (case-insensitive compare)
// 1000:15dc FUN_1000_15dc()           strlen
// 1000:1600 FUN_1000_1600()           strncpy
// 1000:1634 FUN_1000_1634()           strstr
// 1000:16a2 FUN_1000_16a2()           [DETAILED] Global memory function resolver
// 1000:1767 FUN_1000_1767()           [DETAILED] GlobalAlloc wrapper
// 1000:178c FUN_1000_178c()           [DETAILED] GlobalFree wrapper
// 1000:17ab FUN_1000_17ab()           [DETAILED] GlobalLock wrapper
// 1000:17ca FUN_1000_17ca()           [DETAILED] GlobalUnlock wrapper
// 1000:17e9 FUN_1000_17e9()           [DETAILED] GlobalHandle wrapper
// 1000:1808 FUN_1000_1808()           GlobalAlloc + Lock (allocate and lock)
// 1000:1827 FUN_1000_1827()           Allocate sound buffer
// 1000:185a FUN_1000_185a()           Allocate wave header structure
// 1000:189a FUN_1000_189a()           GlobalUnlock + Free (unlock and free)
// 1000:18cd FUN_1000_18cd()           RTL heap initialization
// 1000:1994 FUN_1000_1994()           CRT signal handler setup
// 1000:1a11 FUN_1000_1a11()           Signal dispatch
// 1000:1b2b FUN_1000_1b2b()           raise() signal implementation
// 1000:1c22 FUN_1000_1c22()           INT 21h file I/O wrapper
// 1000:1c76 FUN_1000_1c76()           File I/O helper
// 1000:1cce FUN_1000_1cce()           File I/O helper
// 1000:1ce6 FUN_1000_1ce6()           File I/O helper
// 1000:1e7c FUN_1000_1e7c()           errno setter
// 1000:1e9a FUN_1000_1e9a()           errno setter with return
// 1000:1ed8 FUN_1000_1ed8()           File I/O open helper
// 1000:1eec FUN_1000_1eec()           File I/O close helper
// 1000:1f04 FUN_1000_1f04()           File I/O lseek helper
// 1000:1f52 FUN_1000_1f52()           File I/O helper
// 1000:1f66 FUN_1000_1f66()           File I/O helper
// 1000:1f81 FUN_1000_1f81()           CRT startup helper
// 1000:2452 FUN_1000_2452()           printf float argument fetch
// 1000:2459 FUN_1000_2459()           printf helper
// 1000:2462 FUN_1000_2462()           printf helper
// 1000:246a FUN_1000_246a()           vsprintf core
// 1000:2484 FUN_1000_2484()           sprintf padding helper
// 1000:2491 FUN_1000_2491()           sprintf padding char output
// 1000:249a FUN_1000_249a()           sprintf buffer flush
// 1000:24ce FUN_1000_24ce()           Full sprintf/vfprintf implementation
// 1000:292c FUN_1000_292c()           File buffer flush (fflush helper)
// 1000:2a5a FUN_1000_2a5a()           Flush all open file streams
// 1000:2b38 FUN_1000_2b38()           File buffer line count
// 1000:2db4 FUN_1000_2db4()           fputc implementation
// 1000:2dd8 FUN_1000_2dd8()           fwrite byte implementation
// 1000:2f82 FUN_1000_2f82()           fwrite block implementation
// 1000:32f7 FUN_1000_32f7()           sprintf entry point
// 1000:3344 FUN_1000_3344()           sscanf get-char helper
// 1000:336e FUN_1000_336e()           sscanf unget-char helper
// 1000:33cc FUN_1000_33cc()           fprintf with text conversion
// 1000:357a FUN_1000_357a()           File open (via INT 21h)
// 1000:359e FUN_1000_359e()           File close
// 1000:35d6 FUN_1000_35d6()           File write (via INT 21h)
// 1000:35f5 FUN_1000_35f5()           File seek (via INT 21h)
// 1000:360b FUN_1000_360b()           Full file open with mode handling
// 1000:379a FUN_1000_379a()           File handle setup (INT 21h)
// 1000:3808 FUN_1000_3808()           File write with error handling
// 1000:3890 FUN_1000_3890()           File read (via INT 21h)
// 1000:392a FUN_1000_392a()           tolower helper
// 1000:395c FUN_1000_395c()           16-bit multiply
// 1000:397d FUN_1000_397d()           32-bit division (software)
// 1000:3a42 FUN_1000_3a42()           32-bit multiply helper
// 1000:3a9a FUN_1000_3a9a()           Integer to ASCII conversion (itoa)
// 1000:3b1a FUN_1000_3b1a()           itoa (decimal, lowercase)
// 1000:3b3a FUN_1000_3b3a()           Empty (ctype table boundary)
// 1000:3b69 FUN_1000_3b69()           strtol implementation (string to long)
// 1000:3e26 thunk_FUN_1000_027e()     [DETAILED] Float format thunk
// 1000:3e2a thunk_FUN_1000_042c()     [DETAILED] Float scan thunk
// 1000:3e2e thunk_FUN_1000_074f()     [DETAILED] Float store thunk
// 1000:3e32 thunk_FUN_1000_0747()     [DETAILED] Float no-op thunk
// 1000:40be FUN_1000_40be()           Heap deallocation
// 1000:40d8 FUN_1000_40d8()           Heap deallocation wrapper
// 1000:4134 FUN_1000_4134()           Heap cleanup (release pool)
// 1000:415e FUN_1000_415e()           Heap allocation with retry
// 1000:41b4 FUN_1000_41b4()           Heap allocation wrapper
// 1000:41cb FUN_1000_41cb()           [DETAILED] Stack overflow check
// 1000:41fe FUN_1000_41fe()           Heap pointer from DI
// 1000:4263 FUN_1000_4263()           Heap allocation (new/delete)
// 1000:43f5 FUN_1000_43f5()           Heap free block management
// 1000:445d FUN_1000_445d()           Heap block size query
// 1000:4473..1000:4fb4                Additional CRT heap/arg/init functions
// 1000:5344 FUN_1000_5344()           Get system date (INT 21h/AH=2A)
// 1000:535d FUN_1000_535d()           Get system time (INT 21h/AH=2C)
//
// --- Segment 1018 (OWL Object module) ---
// 1018:06ff FUN_1018_06ff()            OWL object boolean getter
// 1018:0e30 FUN_1018_0e30()            OWL object word getter
// 1018:0e48 FUN_1018_0e48()            OWL object word setter
// 1018:11a4 FUN_1018_11a4()            OWL string comparison
// 1018:11f7 FUN_1018_11f7()            OWL window list enumeration
//
// --- Segment 1050 (OWL diagnostics) ---
// 1050:19ba FUN_1050_19ba()            OWL error message display
//
// --- Segment 1080 (OWL base classes) ---
// 1080:00c0 FUN_1080_00c0()            OWL object construction
// 1080:0b10 FUN_1080_0b10()            DLL load with path search
//
// --- Segment 1088 (OWL component) ---
// 1088:0091 FUN_1088_0091()            OWL cleanup helper
//
// --- Segment 1090 (OWL module table) ---
// 1090:0000 FUN_1090_0000()            OWL module registration
// 1090:003a FUN_1090_003a()            OWL module deregistration
//
// --- Segment 1098 (OWL callback) ---
// 1098:1a01 FUN_1098_1a01()            OWL callback dispatch
//
// --- Segment 10a0 (OWL window base) ---
// 10a0:02f5 FUN_10a0_02f5()            OWL window message dispatch
// 10a0:14ec FUN_10a0_14ec()            Open main resource file
//
// --- Segment 10a8 (OWL frame window) ---
// 10a8:0080 FUN_10a8_0080()            OWL application init
// 10a8:014e FUN_10a8_014e()            OWL frame window init
// 10a8:04ae FUN_10a8_04ae()            OWL resource loading
// 10a8:0c53 FUN_10a8_0c53()            Menu initialization
//
// --- Segment 10b0 (OWL script loading) ---
// 10b0:0321 FUN_10b0_0321()            [DETAILED] DLL load with path search
// 10b0:0373 FUN_10b0_0373()            [DETAILED] Get _SCRIPTMAIN entry point
// 10b0:03bd FUN_10b0_03bd()            Script object initialization
// 10b0:0401 FUN_10b0_0401()            Script play function dispatch
//
// --- Segment 10c0 (OWL DDE client conv) ---
// 10c0:0ede FUN_10c0_0ede()            DDE client connection setup
// 10c0:0f32 FUN_10c0_0f32()            OWL main window creation
//
// --- Segment 10d0 (OWL region) ---
// 10d0:0772 FUN_10d0_0772()            Region offset operation
//
// --- Segment 10e0 (OWL sound system) ---
// 10e0:08ae FUN_10e0_08ae()            Sound capability check
// 10e0:0cc1 FUN_10e0_0cc1()            Sound system flush
//
// --- Segment 1110 (OWL DDE application module) ---
// 1110:0000 FUN_1110_0000()            [DETAILED] Formatted error MessageBox
// 1110:00d7 FUN_1110_00d7()            [DETAILED] DDE client conversation setup
// 1110:013f @_DDECALLBACK()            [DETAILED] DDEML callback function
// 1110:0265 FUN_1110_0265()            [DETAILED] DDE client initialization
// 1110:02fe FUN_1110_02fe()            [DETAILED] DDE client cleanup
// 1110:0362 FUN_1110_0362()            [DETAILED] DDE connect/execute
// 1110:041b FUN_1110_041b()            [DETAILED] DDE transaction
// 1110:04d9 FUN_1110_04d9()            [DETAILED] Previous instance check
// 1110:051f FUN_1110_051f()            [DETAILED] Module filename resolver
// 1110:05ae FUN_1110_05ae()            [DETAILED] OWL WinMain (main app loop)
// 1110:072c FUN_1110_072c()            Empty function
// 1110:0741 FUN_1110_0741()            OWL message loop (GetMessage/DispatchMessage)
// 1110:1354 FUN_1110_1354()            OWL timer/message dispatch
// 1110:15bf FUN_1110_15bf()            OWL cleanup call
// 1110:189d FUN_1110_189d()            OWL instance data getter
//
// --- Segment 1118 (OWL DDE data) ---
// 1118:00d6 FUN_1118_00d6()            DDE data handle creation
// 1118:0cfe FUN_1118_0cfe()            DDE region operation
//
// --- Segment 1120 (OWL registration dialog?) ---
// 1120:0000 FUN_1120_0000()            OWL registration/setup check
//
// --- Segment 1128 (OWL window class) ---
// 1128:00ac FUN_1128_00ac()            OWL window paint/dispatch
// 1128:01a7 FUN_1128_01a7()            OWL window show
// 1128:0432 FUN_1128_0432()            OWL window move
// 1128:0470 FUN_1128_0470()            OWL window region offset
// 1128:04d4 FUN_1128_04d4()            OWL window geometry set
// 1128:078b FUN_1128_078b()            OWL window region query
// 1128:07be FUN_1128_07be()            [DETAILED] Window class registration
// 1128:0841 FUN_1128_0841()            [DETAILED] Window rect adjustment
// 1128:0987 FUN_1128_0987()            [DETAILED] Main window creation
// 1128:09da FUN_1128_09da()            OWL window ID set
// 1128:0a19 FUN_1128_0a19()            OWL window default rect
// 1128:0a58 FUN_1128_0a58()            OWL window style set
// 1128:0f1d FUN_1128_0f1d()            OWL window handle store
//
// --- Segment 1130 (Speech/Movie subsystem) ---
// 1130:0000 FUN_1130_0000()            Speech error display (MessageBox)
// 1130:0079 FUN_1130_0079()            Speech engine start
// 1130:00aa FUN_1130_00aa()            [DETAILED] Speech proc resolver
// 1130:020e FUN_1130_020e()            [DETAILED] Speech DLL init
//
// --- Segment 1138 (Borland RTL init) ---
// 1138:0363 FUN_1138_0363()            RTL exception handling init
//
// --- Segment 1208 (Win16 API import stubs) ---
// All functions in this segment are NE import thunks (halt_baddata = far jmp).
// They resolve to USER.EXE, KERNEL.EXE, GDI.EXE, and other Win16 DLLs.
// Examples: GLOBALALLOC, GLOBALFREE, MESSAGEBOX, SENDMESSAGE, POSTMESSAGE,
// LOADLIBRARY, GETPROCADDRESS, CREATEWINDOW, REGISTERCLASS, etc.
// These are NOT real functions - they're jump table entries that Ghidra
// couldn't fully resolve. The actual implementation is in the Windows kernel.
