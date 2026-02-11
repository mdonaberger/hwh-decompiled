//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 11e0:02f8_DISPATCHMESSAGE.c
// Function: 11e0:02f8_DISPATCHMESSAGE
// Address: 11e0:02f8
// Segment: 11e0 - Windows API thunks - Windows 3.1 API proxy functions
//
// Description:
//   Dispatch message - Dispatches to window procedure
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

/* Function: DISPATCHMESSAGE at 11e0:02f8 */

/* WARNING: Control flow encountered bad instruction data */

void DISPATCHMESSAGE(void)
// Dispatch message - Dispatches message to window procedure

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



