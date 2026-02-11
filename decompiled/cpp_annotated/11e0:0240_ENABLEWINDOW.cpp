//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 11e0:0240_ENABLEWINDOW.c
// Function: 11e0:0240_ENABLEWINDOW
// Address: 11e0:0240
// Segment: 11e0 - Windows API thunks - Windows 3.1 API proxy functions
//
// Description:
//   Enable window - Enables/disables window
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

/* Function: ENABLEWINDOW at 11e0:0240 */

/* WARNING: Control flow encountered bad instruction data */

void ENABLEWINDOW(void)
// Enable window - Enables or disables window input

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



