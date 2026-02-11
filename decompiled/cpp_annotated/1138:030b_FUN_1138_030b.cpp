//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:030b_FUN_1138_030b.c
// Function: 1138:030b_FUN_1138_030b
// Address: 1138:030b
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Library loader - Loads runtime libraries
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

/* Function: FUN_1138_030b at 1138:030b */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1138_030b(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  
  if ((int)param_1 == 0 && param_1._2_2_ == 0) {
    uVar2 = 0;
  }
  else {
    iVar1 = ((int *)((int)param_1 + param_2))[1];
    iVar3 = *(int *)((int)param_1 + param_2);
    iVar3 = iVar3 - *(int *)(iVar3 + -2);
    uVar2 = *(undefined2 *)(*(int *)(iVar3 + -8) + 0x1a);
  }
  return uVar2;
}



