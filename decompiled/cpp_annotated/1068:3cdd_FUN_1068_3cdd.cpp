//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:3cdd_FUN_1068_3cdd.c
// Function: 1068:3cdd_FUN_1068_3cdd
// Address: 1068:3cdd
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

/* Function: FUN_1068_3cdd at 1068:3cdd */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_3cdd(long param_1,long param_2)

{
  long lVar1;
  undefined2 *puVar2;
  int *piVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined4 *puVar7;
  uint uVar8;
  uint uVar9;
  ulong in_EDX;
  // Register variable - x86 register passed by caller
  int iVar10;
  int iVar11;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  long local_3a;
  undefined4 local_36;
  long local_32;
  undefined4 *local_2e;
  undefined2 local_26;
  undefined4 *puVar14;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1138_0000();
  iVar5 = FUN_1068_0ea7((uint)param_1,param_1._2_2_);
  uVar4 = (undefined2)in_EDX;
  uVar6 = FUN_10a8_03dd((*(long *)((uint)param_1 + 0x1d) - param_2) + 1);
  *(undefined2 *)(iVar5 + 0x45) = (int)in_EDX;
  *(undefined2 *)(iVar5 + 0x43) = uVar6;
  if (0 < *(long *)((uint)param_1 + 0x1d) - param_2) {
    puVar2 = (undefined2 *)*(undefined4 *)(iVar5 + 0x43);
    piVar3 = (int *)*(undefined4 *)((uint)param_1 + 0x43);
    FUN_1120_103c(*piVar3 + (int)param_2,((int *)piVar3)[1],*puVar2,((undefined2 *)puVar2)[1],
                  *(long *)((uint)param_1 + 0x1d) - param_2);
  }
  *(undefined1 *)
   ((int)*(undefined4 *)*(undefined4 *)(iVar5 + 0x43) +
   (*(int *)((uint)param_1 + 0x1d) - (int)param_2)) = 0;
  FUN_1068_17b8(iVar5,uVar4,*(long *)((uint)param_1 + 0x1d) - param_2);
  FUN_1068_17b8((uint)param_1,param_1._2_2_,(int)param_2,(int)((ulong)param_2 >> 0x10));
  uVar8 = (uint)in_EDX;
  if (*(long *)((uint)param_1 + 0x31) != 0) {
    puVar7 = (undefined4 *)FUN_1000_415e(0x18);
    puVar14 = puVar7;
    if (puVar7 != (undefined4 *)0x0 || uVar8 != 0) {
      local_2e = (undefined4 *)CONCAT22(uVar8,puVar7);
      uVar9 = uVar8;
      if (local_2e == (undefined4 *)0x0) {
        puVar14 = (undefined4 *)0x18;
        puVar7 = (undefined4 *)FUN_1000_415e();
        local_2e = (undefined4 *)CONCAT22(uVar9,puVar7);
      }
      if (puVar7 != (undefined4 *)0x0 || uVar9 != 0) {
        uVar6 = (undefined2)((ulong)local_2e >> 0x10);
        puVar7 = (undefined4 *)local_2e;
        puVar7[1] = 0xffffd8f0;
        *local_2e = 0xffffd8f0;
        puVar7[3] = 0xffffd8f0;
        puVar7[2] = 0xffffd8f0;
        puVar7[4] = 0xffffd8f0;
        puVar7[5] = 0xffffd8f0;
      }
    }
    in_EDX = (ulong)uVar8;
    *(uint *)(iVar5 + 0x33) = uVar8;
    *(undefined2 *)(iVar5 + 0x31) = puVar14;
    FUN_1000_480f(*(undefined2 *)((uint)param_1 + 0x31),*(undefined2 *)((uint)param_1 + 0x33),
                  *(undefined2 *)(iVar5 + 0x31),*(undefined2 *)(iVar5 + 0x33));
  }
  if (param_2 == 0) {
    uVar6 = (undefined2)((ulong)*(undefined4 *)((uint)param_1 + 0x2d) >> 0x10);
    iVar10 = (int)*(undefined4 *)((uint)param_1 + 0x2d);
    uVar8 = *(uint *)(iVar10 + 0x12);
    in_EDX = (ulong)uVar8;
    if (((*(int *)(iVar10 + 0x14) == param_1._2_2_) && (uVar8 == (uint)param_1)) &&
       (uVar6 = (undefined2)((ulong)*(undefined4 *)((uint)param_1 + 0x2d) >> 0x10),
       iVar10 = (int)*(undefined4 *)((uint)param_1 + 0x2d),
       *(int *)(iVar10 + 0xc) != 0 || *(int *)(iVar10 + 0xe) != 0)) {
      uVar6 = (undefined2)((ulong)*(undefined4 *)((uint)param_1 + 0x2d) >> 0x10);
      iVar10 = (int)*(undefined4 *)((uint)param_1 + 0x2d);
      uVar8 = *(uint *)(iVar10 + 0xc);
      in_EDX = (ulong)uVar8;
      *(undefined2 *)((uint)param_1 + 0x2f) = *(undefined2 *)(iVar10 + 0xe);
      *(uint *)((uint)param_1 + 0x2d) = uVar8;
    }
  }
  local_32 = *(long *)((uint)param_1 + 0x1d);
  lVar1 = *(long *)((uint)param_1 + 0x2d);
  uVar6 = FUN_1068_138a((uint)param_1,param_1._2_2_);
  uVar12 = (undefined2)in_EDX;
  local_36._2_2_ = (undefined2)((ulong)lVar1 >> 0x10);
  local_36._0_2_ = (int)lVar1;
  uVar8 = FUN_1030_0ed2((int)local_36,local_36._2_2_);
  local_3a = *(long *)((int)local_36 + 0x40) -
             (CONCAT22(uVar12,uVar6) - ((ulong)uVar8 | in_EDX << 0x10));
             // Register variable - x86 register passed by caller
  local_36 = lVar1;
  if ((*(long *)((uint)param_1 + 0x1d) < local_3a) && (0 < *(long *)(iVar5 + 0x1d))) {
    *(undefined1 *)((uint)param_1 + 0x3d) = 0;
  }
  while( true ) {
    uVar6 = (undefined2)((ulong)local_36 >> 0x10);
    iVar10 = (int)local_36;
    if ((*(long *)(iVar10 + 8) == 0) || (local_32 < local_3a)) break;
    local_32 = local_32 - local_3a;
    local_36 = *(long *)(iVar10 + 8);
    local_3a = *(long *)((int)local_36 + 0x40);
  }
  *(long *)(iVar5 + 0x2d) = local_36;
  if ((((*(long *)(iVar5 + 0x1d) == 0) && (local_32 == 0)) &&
      (*(long *)(iVar5 + 0x2d) != *(long *)((uint)param_1 + 0x2d))) &&
     (uVar12 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x2d) >> 0x10),
     iVar11 = (int)*(undefined4 *)(iVar5 + 0x2d),
     *(int *)(iVar11 + 0xc) != 0 || *(int *)(iVar11 + 0xe) != 0)) {
    uVar13 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x2d) >> 0x10);
    iVar11 = (int)*(undefined4 *)(iVar5 + 0x2d);
    uVar12 = *(undefined2 *)(iVar11 + 0xc);
    *(undefined2 *)(iVar5 + 0x2f) = *(undefined2 *)(iVar11 + 0xe);
    *(undefined2 *)(iVar5 + 0x2d) = uVar12;
  }
  if (((*(long *)(iVar10 + 0x12) == param_1) &&
      (*(long *)(iVar10 + 0x16) == *(long *)((uint)param_1 + 0x1d))) &&
     ((0 < *(long *)((uint)param_1 + 0x1d) || (*(long *)((uint)param_1 + 0x2d) != local_36)))) {
    FUN_1030_081d(iVar10,uVar6,iVar5,uVar4,0,0);
  }
  else {
    *(undefined1 *)(iVar10 + 0x58) = 0;
  }
  local_36 = *(long *)(iVar10 + 8);
  while (local_36 != 0) {
    uVar6 = (undefined2)((ulong)local_36 >> 0x10);
    iVar10 = (int)local_36;
    if (*(long *)(iVar10 + 0x12) != param_1) break;
    FUN_1030_081d(iVar10,uVar6,iVar5,uVar4,
                  *(long *)(iVar10 + 0x16) - *(long *)((uint)param_1 + 0x1d));
    local_36 = *(long *)(iVar10 + 8);
  }
  *(undefined2 *)0x14 = local_26;
  return iVar5;
}



