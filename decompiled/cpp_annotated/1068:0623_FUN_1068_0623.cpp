//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:0623_FUN_1068_0623.c
// Function: 1068:0623_FUN_1068_0623
// Address: 1068:0623
// Segment: 1068 - Unknown segment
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

/* Function: FUN_1068_0623 at 1068:0623 */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_0623(long param_1)

{
  long lVar1;
  char cVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 local_2e;
  long local_2a;
  undefined2 local_26;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1138_0000();
  FUN_1068_07de((int)param_1,param_1._2_2_);
  local_2a = *(long *)((int)param_1 + 0xc);
  if (local_2a != 0) {
    cVar2 = FUN_1068_07de((undefined2)local_2a,(int)((ulong)local_2a >> 0x10));
    if (cVar2 != '\0') goto LAB_1068_067b;
  }
  local_2a = param_1;
LAB_1068_067b:
  uVar6 = (undefined2)((ulong)local_2a >> 0x10);
  iVar4 = (int)local_2a;
  if (((*(long *)(iVar4 + 8) != 0) && (*(char *)((int)*(undefined4 *)(iVar4 + 8) + 0x18) != '\0'))
     && (*(long *)((int)*(undefined4 *)(iVar4 + 8) + 0x19) < 3)) {
    FUN_1068_0623(*(undefined2 *)(iVar4 + 8),*(undefined2 *)(iVar4 + 10));
  }
  if ((*(long *)(iVar4 + 8) != 0) && (*(long *)((int)*(undefined4 *)(iVar4 + 8) + 0x19) == 1)) {
    lVar1 = *(long *)(iVar4 + 0x14);
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 8) >> 0x10);
    iVar5 = (int)*(undefined4 *)(iVar4 + 8);
    local_2e._2_2_ = (undefined2)((ulong)lVar1 >> 0x10);
    local_2e._0_2_ = (undefined2)lVar1;
    *(undefined2 *)(iVar5 + 0x16) = local_2e._2_2_;
    *(undefined2 *)(iVar5 + 0x14) = (undefined2)local_2e;
    *(undefined4 *)((int)*(undefined4 *)(iVar4 + 8) + 0x19) = *(undefined4 *)(iVar4 + 0x19);
    for (local_2e = lVar1; local_2e != 0; local_2e = *(long *)((int)local_2e + 0x10)) {
      uVar7 = (undefined2)((ulong)local_2e >> 0x10);
      *(undefined4 *)((int)local_2e + 8) = *(undefined4 *)(iVar4 + 8);
    }
    *(undefined4 *)(iVar4 + 0xc) = 0;
    *(undefined4 *)(iVar4 + 0x10) = 0;
    *(undefined4 *)(iVar4 + 8) = 0;
    *(undefined4 *)(iVar4 + 0x14) = 0;
    *(undefined4 *)(iVar4 + 0x21) = 0;
    *(undefined4 *)(iVar4 + 0x1d) = 0;
    if (local_2a != 0) {
      uVar3 = FUN_1138_030b(0);
      *(long *)0x10 = *(long *)0x10 + (ulong)uVar3;
      (*(code *)*(undefined2 *)_DAT_0003_0003)
                ((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,3);
                // String constant reference
    }
  }
  *(undefined2 *)0x14 = local_26;
  return;
}



