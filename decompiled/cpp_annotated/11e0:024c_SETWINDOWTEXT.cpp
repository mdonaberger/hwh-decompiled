//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 11e0:024c_SETWINDOWTEXT.c
// Function: 11e0:024c_SETWINDOWTEXT
// Address: 11e0:024c
// Segment: 11e0 - Windows API thunks - Windows 3.1 API proxy functions
//
// Description:
//   Set window text - Changes window text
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

/* Function: SETWINDOWTEXT at 11e0:024c */

/* WARNING: Control flow encountered bad instruction data */

void SETWINDOWTEXT(void)
// Set window text - Changes window title or control text

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



