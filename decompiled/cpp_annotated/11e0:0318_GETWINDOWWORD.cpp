//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 11e0:0318_GETWINDOWWORD.c
// Function: 11e0:0318_GETWINDOWWORD
// Address: 11e0:0318
// Segment: 11e0 - Windows API thunks - Windows 3.1 API proxy functions
//
// Description:
//   Get window word - Gets 16-bit property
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

/* Function: GETWINDOWWORD at 11e0:0318 */

/* WARNING: Control flow encountered bad instruction data */

void GETWINDOWWORD(void)
// Get window word - Retrieves 16-bit window property

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



