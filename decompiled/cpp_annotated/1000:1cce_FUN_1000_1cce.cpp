//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1cce_FUN_1000_1cce.c
// Function: 1000:1cce_FUN_1000_1cce
// Address: 1000:1cce
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   High score - Manages high score table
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

/* Function: FUN_1000_1cce at 1000:1cce */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_1cce(int *param_1)

{
  code *pcVar1;
  byte bVar2;
  
  pcVar1 = (code *)swi(0x21);
  bVar2 = (*pcVar1)();
  *param_1 = bVar2 + 1;
  return;
}



