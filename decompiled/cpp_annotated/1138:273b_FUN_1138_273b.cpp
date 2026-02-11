//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:273b_FUN_1138_273b.c
// Function: 1138:273b_FUN_1138_273b
// Address: 1138:273b
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Runtime cleanup - Cleans up runtime resources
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

/* Function: FUN_1138_273b at 1138:273b */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1138_273b(undefined2 param_1)

{
  int iVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  
  iVar1 = FUN_1000_1b2b();
  FUN_1138_2540(*(undefined2 *)*(undefined4 *)(iVar1 + 4),param_1);
  return;
}



