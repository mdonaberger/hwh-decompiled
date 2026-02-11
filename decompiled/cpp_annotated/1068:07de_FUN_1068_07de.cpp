//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:07de_FUN_1068_07de.c
// Function: 1068:07de_FUN_1068_07de
// Address: 1068:07de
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

/* Function: FUN_1068_07de at 1068:07de */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_07de(undefined4 param_1)

{
  long *plVar1;
  char cVar2;
  long lVar3;
  undefined4 uVar4;
  uint uVar5;
  ulong uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  long local_2a;
  undefined2 local_26;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar5 = FUN_1138_0000();
  uVar6 = (ulong)uVar5;
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  if ((*(long *)(iVar7 + 0x10) != 0) &&
     (((*(long *)(iVar7 + 0x14) == 0 ||
       (uVar11 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x10) >> 0x10),
       iVar8 = (int)*(undefined4 *)(iVar7 + 0x10),
       *(int *)(iVar8 + 0x14) == 0 && *(int *)(iVar8 + 0x16) == 0)) ||
      ((uVar6 = *(long *)(iVar7 + 0x19) + *(long *)((int)*(undefined4 *)(iVar7 + 0x10) + 0x19),
       (long)uVar6 < 5 &&
       (cVar2 = *(char *)((int)*(undefined4 *)(iVar7 + 0x14) + 0x18),
       uVar6 = CONCAT31((int3)(uVar6 >> 8),cVar2),
       uVar4 = *(undefined4 *)((int)*(undefined4 *)(iVar7 + 0x10) + 0x14),
       cVar2 == *(char *)((int)uVar4 + 0x18))))))) {
    *(long *)(iVar7 + 0x1d) =
         *(long *)(iVar7 + 0x1d) + *(long *)((int)*(undefined4 *)(iVar7 + 0x10) + 0x1d);
    *(long *)(iVar7 + 0x21) =
         *(long *)(iVar7 + 0x21) + *(long *)((int)*(undefined4 *)(iVar7 + 0x10) + 0x21);
    *(long *)(iVar7 + 0x19) =
         *(long *)(iVar7 + 0x19) + *(long *)((int)*(undefined4 *)(iVar7 + 0x10) + 0x19);
    local_2a = *(long *)(iVar7 + 0x14);
    if (local_2a == 0) {
      uVar12 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x10) >> 0x10);
      iVar8 = (int)*(undefined4 *)(iVar7 + 0x10);
      uVar11 = *(undefined2 *)(iVar8 + 0x14);
      *(undefined2 *)(iVar7 + 0x16) = *(undefined2 *)(iVar8 + 0x16);
      *(undefined2 *)(iVar7 + 0x14) = uVar11;
      local_2a = *(long *)(iVar7 + 0x14);
    }
    else {
      while( true ) {
        uVar11 = (undefined2)((ulong)local_2a >> 0x10);
        iVar8 = (int)local_2a;
        if (*(long *)(iVar8 + 0x10) == 0) break;
        local_2a = *(long *)(iVar8 + 0x10);
      }
      uVar13 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x10) >> 0x10);
      iVar9 = (int)*(undefined4 *)(iVar7 + 0x10);
      uVar12 = *(undefined2 *)(iVar9 + 0x14);
      *(undefined2 *)(iVar8 + 0x12) = *(undefined2 *)(iVar9 + 0x16);
      *(undefined2 *)(iVar8 + 0x10) = uVar12;
      if (*(long *)(iVar8 + 0x10) != 0) {
        uVar12 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 0x10) >> 0x10);
        iVar9 = (int)*(undefined4 *)(iVar8 + 0x10);
        *(undefined2 *)(iVar9 + 0xe) = uVar11;
        *(int *)(iVar9 + 0xc) = iVar8;
      }
      local_2a = *(long *)(iVar8 + 0x10);
    }
    for (; local_2a != 0; local_2a = *(long *)((int)local_2a + 0x10)) {
      uVar11 = (undefined2)((ulong)local_2a >> 0x10);
      *(undefined4 *)((int)local_2a + 8) = param_1;
    }
    lVar3 = *(long *)(iVar7 + 0x10);
    uVar12 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x10) >> 0x10);
    iVar8 = (int)*(undefined4 *)(iVar7 + 0x10);
    uVar11 = *(undefined2 *)(iVar8 + 0x10);
    *(undefined2 *)(iVar7 + 0x12) = *(undefined2 *)(iVar8 + 0x12);
    *(undefined2 *)(iVar7 + 0x10) = uVar11;
    if (*(long *)(iVar7 + 0x10) != 0) {
      uVar11 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x10) >> 0x10);
      iVar8 = (int)*(undefined4 *)(iVar7 + 0x10);
      *(undefined2 *)(iVar8 + 0xe) = uVar10;
      *(int *)(iVar8 + 0xc) = iVar7;
    }
    uVar11 = (undefined2)((ulong)lVar3 >> 0x10);
    iVar8 = (int)lVar3;
    *(undefined4 *)(iVar8 + 0xc) = 0;
    *(undefined4 *)(iVar8 + 0x10) = 0;
    *(undefined4 *)(iVar8 + 8) = 0;
    *(undefined4 *)(iVar8 + 0x14) = 0;
    *(undefined4 *)(iVar8 + 0x21) = 0;
    *(undefined4 *)(iVar8 + 0x1d) = 0;
    uVar6 = 0;
    if (lVar3 != 0) {
      uVar5 = FUN_1138_030b(0);
      *(long *)0x10 = *(long *)0x10 + (ulong)uVar5;
      uVar5 = (*(code *)*(undefined2 *)_DAT_0003_0003)
                        ((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,3);
                        // String constant reference
      uVar6 = (ulong)uVar5;
    }
    plVar1 = (long *)((int)*(undefined4 *)(iVar7 + 8) + 0x19);
    *plVar1 = *plVar1 + -1;
    *(undefined2 *)0x14 = local_26;
    return (uint)CONCAT31((int3)(uVar6 >> 8),1);
  }
  *(undefined2 *)0x14 = local_26;
  return (uint)uVar6 & 0xff00;
}



