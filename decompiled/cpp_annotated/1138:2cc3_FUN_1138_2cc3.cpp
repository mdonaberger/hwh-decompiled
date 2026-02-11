//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:2cc3_FUN_1138_2cc3.c
// Function: 1138:2cc3_FUN_1138_2cc3
// Address: 1138:2cc3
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

/* Function: FUN_1138_2cc3 at 1138:2cc3 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1138_2cc3(int param_1,undefined2 param_2,int *param_3,int *param_4,undefined2 param_5,
             undefined2 param_6,int param_7,undefined2 param_8)

{
  int *piVar1;
  int iVar2;
  int *piVar3;
  undefined4 local_6;
  
  while (piVar3 = (int *)param_3, piVar1 = (int *)param_3 + -4,
        param_3 = (int *)CONCAT22(param_3._2_2_,piVar1), param_4 <= piVar1) {
    local_6 = (undefined2 *)CONCAT22(param_2,(undefined2 *)(param_1 + piVar3[-2]));
    if (param_7 != 0) {
      local_6 = (undefined2 *)CONCAT22(param_2,(undefined2 *)*local_6);
    }
    iVar2 = piVar3[-3];
    if ((*(byte *)(*param_3 + 8) & 2) != 0) {
      FUN_1138_2d42((undefined2 *)local_6,local_6._2_2_,*param_3,iVar2,param_6,0,0,param_8);
      param_6 = 0;
    }
  }
  return;
}



