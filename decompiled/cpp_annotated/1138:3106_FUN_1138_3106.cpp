//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:3106_FUN_1138_3106.c
// Function: 1138:3106_FUN_1138_3106
// Address: 1138:3106
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1138_3106 at 1138:3106 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1138_3106(int param_1,undefined2 param_2,int *param_3)

{
  int iVar1;
  int *piVar2;
  int iVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 local_a;
  
  iVar3 = param_3[1];
  iVar1 = *param_3;
  if (((*(uint *)(iVar1 + 8) & 0x50) == 0x50) && (*(int *)(iVar1 + 6) != -1)) {
    piVar2 = (int *)(param_1 + *(int *)(iVar1 + 6));
    local_a = (int *)CONCAT22(param_2,piVar2);
    if ((*(byte *)(iVar1 + 9) & 0x10) == 0) {
      iVar3 = *local_a;
      local_a._2_2_ = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
    }
    else {
      iVar3 = *local_a;
      local_a._2_2_ = (char *)piVar2[1];
    }
    param_1 = param_1 - *(int *)(iVar3 + -4);
    iVar3 = iVar3 - *(int *)(iVar3 + -2);
    iVar1 = *(int *)(iVar3 + -8);
    param_3[1] = *(int *)(iVar3 + -6);
    *param_3 = iVar1;
  }
  return param_1;
}



