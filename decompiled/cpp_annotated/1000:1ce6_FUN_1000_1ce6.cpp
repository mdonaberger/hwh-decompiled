//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1ce6_FUN_1000_1ce6.c
// Function: 1000:1ce6_FUN_1000_1ce6
// Address: 1000:1ce6
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Achievements - Manages achievements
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

/* Function: FUN_1000_1ce6 at 1000:1ce6 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_1ce6(undefined2 param_1,uint *param_2)

{
  code *pcVar1;
  byte bVar2;
  
  pcVar1 = (code *)swi(0x21);
  bVar2 = (*pcVar1)();
  *param_2 = (uint)bVar2;
  return;
}



