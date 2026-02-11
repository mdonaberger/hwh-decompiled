//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1c76_FUN_1000_1c76.c
// Function: 1000:1c76_FUN_1000_1c76
// Address: 1000:1c76
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Load game - Loads game state from file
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

/* Function: FUN_1000_1c76 at 1000:1c76 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_1c76(int param_1)

{
  undefined2 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  FUN_1000_1ce6(param_1,&local_4);
  FUN_1000_1cce(&local_4);
  if (local_4 == param_1) {
    uVar1 = 0;
  }
  else {
    uVar1 = 0xffff;
  }
  return uVar1;
}



