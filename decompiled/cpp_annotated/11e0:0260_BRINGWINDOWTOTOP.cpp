//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 11e0:0260_BRINGWINDOWTOTOP.c
// Function: 11e0:0260_BRINGWINDOWTOTOP
// Address: 11e0:0260
// Segment: 11e0 - Windows API thunks - Windows 3.1 API proxy functions
//
// Description:
//   Bring window to top - Brings to foreground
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

/* Function: BRINGWINDOWTOTOP at 11e0:0260 */

/* WARNING: Control flow encountered bad instruction data */

void BRINGWINDOWTOTOP(void)
// Bring window to top - Brings window to foreground

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



