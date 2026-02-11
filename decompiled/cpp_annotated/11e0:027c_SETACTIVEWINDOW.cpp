//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 11e0:027c_SETACTIVEWINDOW.c
// Function: 11e0:027c_SETACTIVEWINDOW
// Address: 11e0:027c
// Segment: 11e0 - Windows API thunks - Windows 3.1 API proxy functions
//
// Description:
//   Set active window - Activates window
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

/* Function: SETACTIVEWINDOW at 11e0:027c */

/* WARNING: Control flow encountered bad instruction data */

void SETACTIVEWINDOW(void)
// Set active window - Activates specified window

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



