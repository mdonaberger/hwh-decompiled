//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1030:0a34_FUN_1030_0a34.c
// Function: 1030:0a34_FUN_1030_0a34
// Address: 1030:0a34
// Segment: 1030 - Code segment - Additional application functions
//
// Description:
//   Segment function - Function in secondary code segment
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

/* Function: FUN_1030_0a34 at 1030:0a34 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1030_0a34(long param_1,long param_2,undefined4 param_3,long *param_4,long *param_5,long param_6)

{
  int iVar1;
  int in_DX;
  // Register variable - x86 register passed by caller
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 local_32;
  undefined4 local_2e;
  long local_2a;
  undefined2 local_26;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1138_0000();
  local_2e = 0;
  local_2a = 0;
  if ((param_2 != 0) && (0 < param_1)) {
    while (0 < param_6) {
      iVar1 = FUN_1000_415e(0x59);
      if (iVar1 != 0 || in_DX != 0) {
        iVar1 = (int)param_2 + (int)*param_4 * 0x22;
        in_DX = param_2._2_2_;
        FUN_1030_03cb(iVar1,param_2._2_2_);
        *(long *)0x10 = *(long *)0x10 + -2;
      }
      local_32 = CONCAT22(in_DX,iVar1);
      uVar3 = (undefined2)((ulong)param_3 >> 0x10);
      iVar2 = (int)param_3;
      if ((*(long *)(iVar2 + (int)*param_4 * 4) == -1) ||
         (param_6 < *(long *)(iVar2 + (int)*param_4 * 4) - *param_5)) {
        *(long *)(iVar1 + 0x40) = param_6;
        if (*(long *)(iVar2 + (int)*param_4 * 4) == -1) {
          *param_5 = 0;
        }
        else {
          *param_5 = *param_5 + param_6;
        }
      }
      else {
        *(long *)(iVar1 + 0x40) = *(long *)(iVar2 + (int)*param_4 * 4) - *param_5;
        *param_4 = *param_4 + 1;
        *param_5 = 0;
      }
      param_6 = param_6 - *(long *)(iVar1 + 0x40);
      if (local_2a == 0) {
        local_2a = local_32;
      }
      else {
        FUN_1030_084a((undefined2)local_2e,local_2e._2_2_,iVar1,in_DX);
        // Register variable - x86 register passed by caller
      }
      local_2e = local_32;
    }
  }
  *(undefined2 *)0x14 = local_26;
  return (undefined2)local_2a;
}



