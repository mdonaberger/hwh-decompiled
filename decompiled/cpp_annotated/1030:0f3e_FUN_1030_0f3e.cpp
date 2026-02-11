//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1030:0f3e_FUN_1030_0f3e.c
// Function: 1030:0f3e_FUN_1030_0f3e
// Address: 1030:0f3e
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

/* Function: FUN_1030_0f3e at 1030:0f3e */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_1030_0f3e(undefined4 param_1)

{
  long lVar1;
  uint uVar2;
  undefined2 uVar3;
  ulong uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  long local_2e;
  undefined4 local_2a;
  undefined2 local_26;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = FUN_1138_0000();
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  if ((*(long *)(iVar5 + 8) == 0) ||
     ((((*(long *)(iVar5 + 0x40) != 0 || (*(long *)(iVar5 + 8) == 0)) ||
       (*(int *)((int)*(undefined4 *)(iVar5 + 8) + 0x10) == 1)) &&
      ((((((*(int *)(iVar5 + 0x10) == 1 || (*(int *)((int)*(undefined4 *)(iVar5 + 8) + 0x10) == 1))
          || ((uVar2 = *(uint *)(iVar5 + 0x1a),
              uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x1a) ||
              ((uVar2 = *(uint *)(iVar5 + 0x1c),
               uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x1c) ||
               (uVar2 = *(uint *)(iVar5 + 0x1e),
               uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x1e))))))) ||
         (uVar2 = *(uint *)(iVar5 + 0x20),
         uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x20))) ||
        (((((uVar2 = *(uint *)(iVar5 + 0x22),
            uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x22) ||
            (uVar2 = *(uint *)(iVar5 + 0x24),
            uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x24))) ||
           (uVar2 = *(uint *)(iVar5 + 0x26),
           uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x26))) ||
          ((uVar2 = *(uint *)(iVar5 + 0x28),
           uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x28) ||
           (uVar2 = *(uint *)(iVar5 + 0x2a),
           uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x2a))))) ||
         ((uVar2 = *(uint *)(iVar5 + 0x2c),
          uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x2c) ||
          ((uVar2 = *(uint *)(iVar5 + 0x2e),
           uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x2e) ||
           (uVar2 = *(uint *)(iVar5 + 0x30),
           uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x30))))))))) ||
       ((uVar2 = *(uint *)(iVar5 + 0x36), uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x36)
        || ((((uVar2 = *(uint *)(iVar5 + 0x3a),
              uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x3a) ||
              (uVar2 = *(uint *)(iVar5 + 0x34),
              uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x34))) ||
             (uVar2 = *(uint *)(iVar5 + 0x38),
             uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x38))) ||
            (uVar2 = *(uint *)(iVar5 + 0x32),
            uVar2 != *(uint *)((int)*(undefined4 *)(iVar5 + 8) + 0x32))))))))))) {
    *(undefined2 *)0x14 = local_26;
    return uVar2 & 0xff00;
  }
  uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 8) >> 0x10);
  iVar6 = (int)*(undefined4 *)(iVar5 + 8);
  uVar3 = *(undefined2 *)(iVar6 + 0x14);
  iVar6 = *(int *)(iVar6 + 0x12);
  local_2a = CONCAT22(uVar3,iVar6);
  local_2e = *(long *)((int)*(undefined4 *)(iVar5 + 8) + 0x40);
  if (*(long *)(iVar5 + 0x12) == local_2a) {
    *(undefined1 *)(iVar5 + 0x58) = 0;
  }
  if ((*(long *)(iVar5 + 0x12) != local_2a) ||
     ((*(long *)(iVar5 + 0x12) == local_2a && (*(long *)(iVar5 + 0x16) == 0)))) {
    *(undefined1 *)(iVar6 + 0x3d) = 0;
  }
  if (*(long *)((int)*(undefined4 *)(iVar5 + 8) + 0x16) != 0) {
    local_2e = local_2e -
               (*(long *)(iVar6 + 0x1d) - *(long *)((int)*(undefined4 *)(iVar5 + 8) + 0x16));
    uVar3 = FUN_1068_0bf7(iVar6,uVar3);
    local_2a = CONCAT22(iVar6,uVar3);
  }
  while (0 < local_2e) {
    uVar3 = (undefined2)((ulong)local_2a >> 0x10);
    iVar7 = (int)local_2a;
    *(undefined4 *)(iVar7 + 0x2d) = param_1;
    local_2e = local_2e - *(long *)(iVar7 + 0x1d);
    uVar3 = FUN_1068_0bf7(iVar7,uVar3);
    local_2a = CONCAT22(iVar6,uVar3);
  }
  while ((local_2e == 0 && (local_2a != 0))) {
    uVar3 = (undefined2)((ulong)local_2a >> 0x10);
    iVar7 = (int)local_2a;
    if (*(long *)(iVar7 + 0x1d) != 0) break;
    *(undefined4 *)(iVar7 + 0x2d) = param_1;
    uVar3 = FUN_1068_0bf7(iVar7,uVar3);
    local_2a = CONCAT22(iVar6,uVar3);
  }
  lVar1 = *(long *)(iVar5 + 8);
  if (*(long *)(iVar5 + 0x40) == 0) {
    FUN_1000_480f(*(int *)(iVar5 + 8) + 0x1a,*(undefined2 *)(iVar5 + 10),iVar5 + 0x1a,uVar8);
  }
  *(long *)(iVar5 + 0x40) =
       *(long *)(iVar5 + 0x40) + *(long *)((int)*(undefined4 *)(iVar5 + 8) + 0x40);
  FUN_1030_08a7(*(undefined2 *)(iVar5 + 8),*(undefined2 *)(iVar5 + 10));
  uVar4 = 0;
  if (lVar1 != 0) {
    uVar2 = FUN_1138_030b(0);
    *(long *)0x10 = *(long *)0x10 + (ulong)uVar2;
    uVar2 = (*(code *)*(undefined2 *)_DAT_0003_0003)
                      ((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,3);
                      // String constant reference
    uVar4 = (ulong)uVar2;
  }
  *(undefined2 *)0x14 = local_26;
  return (uint)CONCAT31((int3)(uVar4 >> 8),1);
}



