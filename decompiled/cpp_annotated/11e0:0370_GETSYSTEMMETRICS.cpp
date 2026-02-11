//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 11e0:0370_GETSYSTEMMETRICS.c
// Function: 11e0:0370_GETSYSTEMMETRICS
// Address: 11e0:0370
// Segment: 11e0 - Windows API thunks - Windows 3.1 API proxy functions
//
// Description:
//   Get system metrics - Gets system config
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

/* Function: GETSYSTEMMETRICS at 11e0:0370 */

/* WARNING: Control flow encountered bad instruction data */

void GETSYSTEMMETRICS(void)
// Get system metrics - Retrieves system configuration values

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



