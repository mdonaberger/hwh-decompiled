//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:178c_FUN_1000_178c.c
// Function: 1000:178c_FUN_1000_178c
// Address: 1000:178c
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Message handler - Processes specific Windows messages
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

/* Function: FUN_1000_178c at 1000:178c */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_178c(void)

{
  if (DAT_1150_8e1a == (code *)0x0 && DAT_1150_8e1c == 0) {
  // Data reference: segment 1150 (Data segment - Global data and strings)
    FUN_1000_16a2();
  }
  (*DAT_1150_8e1a)();
  // Data reference: segment 1150 (Data segment - Global data and strings)
  return;
}



