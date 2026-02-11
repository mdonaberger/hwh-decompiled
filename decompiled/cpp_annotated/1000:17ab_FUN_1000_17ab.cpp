//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:17ab_FUN_1000_17ab.c
// Function: 1000:17ab_FUN_1000_17ab
// Address: 1000:17ab
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Command handler - Processes menu/toolbar commands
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

/* Function: FUN_1000_17ab at 1000:17ab */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_17ab(void)

{
  if (DAT_1150_8e1e == (code *)0x0 && DAT_1150_8e20 == 0) {
  // Data reference: segment 1150 (Data segment - Global data and strings)
    FUN_1000_16a2();
  }
  (*DAT_1150_8e1e)();
  // Data reference: segment 1150 (Data segment - Global data and strings)
  return;
}



