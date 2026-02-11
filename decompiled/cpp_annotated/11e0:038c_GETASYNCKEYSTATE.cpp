//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 11e0:038c_GETASYNCKEYSTATE.c
// Function: 11e0:038c_GETASYNCKEYSTATE
// Address: 11e0:038c
// Segment: 11e0 - Windows API thunks - Windows 3.1 API proxy functions
//
// Description:
//   Get async key state - Gets current input state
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

/* Function: GETASYNCKEYSTATE at 11e0:038c */

/* WARNING: Control flow encountered bad instruction data */

void GETASYNCKEYSTATE(void)
// Get async key state - Retrieves key state for current input

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



