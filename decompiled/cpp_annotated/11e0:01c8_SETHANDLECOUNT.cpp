//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 11e0:01c8_SETHANDLECOUNT.c
// Function: 11e0:01c8_SETHANDLECOUNT
// Address: 11e0:01c8
// Segment: 11e0 - Windows API thunks - Windows 3.1 API proxy functions
//
// Description:
//   Application function - Part of Hollywood High game logic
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

/* Function: SETHANDLECOUNT at 11e0:01c8 */

/* WARNING: Control flow encountered bad instruction data */

void SETHANDLECOUNT(void)
// Set handle count - Increases handle table size

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



