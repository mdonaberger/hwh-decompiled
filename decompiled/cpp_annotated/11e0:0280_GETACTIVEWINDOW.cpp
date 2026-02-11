//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 11e0:0280_GETACTIVEWINDOW.c
// Function: 11e0:0280_GETACTIVEWINDOW
// Address: 11e0:0280
// Segment: 11e0 - Windows API thunks - Windows 3.1 API proxy functions
//
// Description:
//   Get active window - Gets active window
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

/* Function: GETACTIVEWINDOW at 11e0:0280 */

/* WARNING: Control flow encountered bad instruction data */

void GETACTIVEWINDOW(void)
// Get active window - Retrieves handle to active window

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



