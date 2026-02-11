//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:0dfe_FUN_1138_0dfe.c
// Function: 1138:0dfe_FUN_1138_0dfe
// Address: 1138:0dfe
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Memory allocator - Runtime memory allocation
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

/* Function: FUN_1138_0dfe at 1138:0dfe */

bool __cdecl16near  // Near call - same segment (16-bit)
FUN_1138_0dfe(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4,
             byte param_5)

{
  uint uVar1;
  bool bVar2;
  int iVar3;
  uint local_6;
  
  iVar3 = FUN_1138_0bb5((int)param_1,param_1._2_2_,(int)param_4,param_4._2_2_,0,param_2,param_3);
  if (iVar3 == 0) {
    uVar1 = *(uint *)((int)param_1 + 2);
    local_6 = *(uint *)((int)param_4 + 2);
    if ((local_6 & 0x20) == 0) {
LAB_1138_0eb4:
      if ((local_6 & 0x10) != 0) {
        if ((param_5 & 1) != 0) goto LAB_1138_0ec0;
        if (((uVar1 & 0x10) != 0) &&
           ((((uVar1 & 0x2000) == 0 || ((local_6 & 0x2000) != 0)) && ((local_6 & 0x40) != 0)))) {
          return (uVar1 & 0x300) == (local_6 & 0x300);
        }
      }
    }
    else {
      iVar3 = FUN_1138_0bb5((int)param_1,param_1._2_2_,*(undefined2 *)((int)param_4 + 6),
                            *(undefined2 *)((int)param_4 + 8),1,param_2,param_3);
      if (iVar3 != 0) goto LAB_1138_0ec0;
      local_6 = *(uint *)(*(int *)((int)param_4 + 6) + 2);
      if ((local_6 & 0x10) != 0) {
        iVar3 = FUN_1138_0bb5((int)param_1,param_1._2_2_,*(int *)((int)param_4 + 6),
                              *(undefined2 *)((int)param_4 + 8),0,param_2,param_3);
        if (iVar3 != 0) goto LAB_1138_0ec0;
        if ((uVar1 & 0x3000) == (local_6 & 0x3000)) goto LAB_1138_0eb4;
      }
    }
    bVar2 = false;
  }
  else {
LAB_1138_0ec0:
    bVar2 = true;
  }
  return bVar2;
}



