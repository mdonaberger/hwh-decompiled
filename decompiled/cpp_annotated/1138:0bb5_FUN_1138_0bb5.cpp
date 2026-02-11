//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:0bb5_FUN_1138_0bb5.c
// Function: 1138:0bb5_FUN_1138_0bb5
// Address: 1138:0bb5
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Runtime startup - Runtime startup routine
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

/* Function: FUN_1138_0bb5 at 1138:0bb5 */

undefined2 __cdecl16near  // Near call - same segment (16-bit)
FUN_1138_0bb5(undefined4 param_1,undefined4 param_2,int param_3,undefined2 param_4,
             undefined2 param_5)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  uint local_6;
  uint local_4;
  
  do {
    if ((param_1._2_2_ == param_2._2_2_) && ((int)param_1 == (int)param_2)) goto LAB_1138_0ce8;
    uVar1 = *(uint *)((int)param_1 + 2);
    uVar2 = *(uint *)((int)param_2 + 2);
    if ((uVar1 & uVar2 & 0x10) == 0) {
      if ((uVar1 & uVar2 & 0x400) == 0) {
        iVar3 = FUN_1138_09c7((int)param_1,param_1._2_2_,(int)param_2,param_2._2_2_);
        if (iVar3 != 0) goto LAB_1138_0ce8;
        if ((((uVar1 & 2) != 0) && ((uVar2 & 1) != 0)) && ((*(byte *)((int)param_1 + 8) & 4) != 0))
        {
          uVar4 = FUN_1138_0a64((int)param_1,param_1._2_2_,(int)param_2,param_2._2_2_,param_4,
                                param_5,1);
          return uVar4;
        }
        goto LAB_1138_0d1f;
      }
      if (((*(int *)((int)param_1 + 0xc) != *(int *)((int)param_2 + 0xc)) ||
          (*(int *)((int)param_1 + 10) != *(int *)((int)param_2 + 10))) &&
         ((param_3 != 0 ||
          ((*(int *)((int)param_1 + 10) != 0 || *(int *)((int)param_2 + 10) != 0) ||
           (*(int *)((int)param_1 + 0xc) != 0 || *(int *)((int)param_2 + 0xc) != 0)))))
      goto LAB_1138_0d1f;
    }
    else {
      local_4 = uVar1 & 0x3300;
      local_6 = uVar2 & 0x3300;
      if (local_4 != local_6) {
        if (param_3 != 0) goto LAB_1138_0d1f;
        if ((uVar1 & 0x300) == (uVar2 & 0x300)) {
LAB_1138_0c43:
          if (((local_4 | 0x3000) == (local_6 | 0x3000)) && ((local_4 & 0x1000) != 0)) {
LAB_1138_0ce8:
            uVar4 = 1;
          }
          else {
LAB_1138_0d1f:
            uVar4 = 0;
          }
          return uVar4;
        }
        if ((~(uVar2 & 0x300) & local_4 & 0x300) != 0) goto LAB_1138_0d1f;
        local_4 = local_4 | 0x300;
        local_6 = local_6 | 0x300;
        if (local_4 != local_6) goto LAB_1138_0c43;
      }
    }
    param_3 = 1;
    param_1 = CONCAT22(*(undefined2 *)((int)param_1 + 8),*(undefined2 *)((int)param_1 + 6));
    param_2 = CONCAT22(*(undefined2 *)((int)param_2 + 8),*(undefined2 *)((int)param_2 + 6));
  } while( true );
}



