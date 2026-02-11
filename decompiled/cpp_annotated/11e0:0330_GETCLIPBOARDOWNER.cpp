//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 11e0:0330_GETCLIPBOARDOWNER.c
// Function: 11e0:0330_GETCLIPBOARDOWNER
// Address: 11e0:0330
// Segment: 11e0 - Windows API thunks - Windows 3.1 API proxy functions
//
// Description:
//   Get clipboard owner - Gets owner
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

/* Function: GETCLIPBOARDOWNER at 11e0:0330 */

/* WARNING: Control flow encountered bad instruction data */

void GETCLIPBOARDOWNER(void)
// Get clipboard owner - Retrieves window owning clipboard

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



