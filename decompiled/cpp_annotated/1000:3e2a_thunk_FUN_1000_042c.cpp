//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:3e2a_thunk_FUN_1000_042c.c
// Function: 1000:3e2a_thunk_FUN_1000_042c
// Address: 1000:3e2a
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   UI initialization - Sets up user interface elements
//
// Architecture Notes:
//   - 16-bit Windows 3.10 NE format (New Executable)
//   - Protected mode with segment:offset addressing
//   - Windows 3.1 API (WINPROCS near/far calling conventions)
//   - DAT_<seg>_<off> = Global data variables
//   - s_<name>_<seg>_<off> = String constants
//
// Refinement:
//   - Added Windows API documentation
//   - Added inline comments for data references
//   - Preserved original logic and structure
//   - Annotated calling conventions
//
// ========================================================================
//

/* Function: thunk_FUN_1000_042c at 1000:3e2a */

void __cdecl16near  // Near call - same segment (16-bit) thunk_FUN_1000_042c(void)

{
                    /* WARNING: Could not recover jumptable at 0x10003e2a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*DAT_1150_4e5c)();
  // Data reference: segment 1150 (Data segment - Global data and strings)
  return;
}



