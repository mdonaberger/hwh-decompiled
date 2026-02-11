//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1030:0be4_FUN_1030_0be4.c
// Function: 1030:0be4_FUN_1030_0be4
// Address: 1030:0be4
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

/* Function: FUN_1030_0be4 at 1030:0be4 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1030_0be4(long param_1,long param_2)

{
  bool bVar1;
  long lVar2;
  int iVar3;
  int in_DX;
  // Register variable - x86 register passed by caller
  long lVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  long local_46;
  undefined4 local_3e;
  undefined4 local_3a;
  long local_36;
  ulong local_32;
  long local_2e;
  undefined4 local_2a;
  undefined2 local_26;
  undefined2 local_1a;
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined2 uStack_12;
  int iStack_10;
  undefined4 uStack_e;
  long *plStack_a;
  
  FUN_1000_41cb();
  FUN_1138_0000();
  plStack_a = (long *)0xc08;
  iVar3 = FUN_1000_415e();
  if (iVar3 != 0 || in_DX != 0) {
    local_1a = 0xe;
    plStack_a = (long *)param_1._2_2_;
    uStack_e = (undefined *)CONCAT22((int)param_1,0x1000);
    iStack_10 = 0xc2a;
    FUN_1030_0557();
    *(long *)0x10 = *(long *)0x10 + -2;
    local_1a = 6;
    iVar3 = (int)param_1;
    in_DX = param_1._2_2_;
  }
  local_2a = CONCAT22(in_DX,iVar3);
  plStack_a = (long *)(int)param_1;
  uStack_e = &UNK_1000_0c54;
  FUN_1030_1f4f();
  uVar6 = (undefined2)((ulong)local_2a >> 0x10);
  iVar3 = (int)local_2a;
  *(undefined2 *)(iVar3 + 0x10) = 0;
  if (*(long *)((int)param_1 + 8) != 0) {
    uVar7 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 8) >> 0x10);
    iVar5 = (int)*(undefined4 *)((int)param_1 + 8);
    *(undefined2 *)(iVar5 + 0xe) = uVar6;
    *(int *)(iVar5 + 0xc) = iVar3;
    in_DX = iVar3;
  }
  *(undefined4 *)(iVar3 + 8) = *(undefined4 *)((int)param_1 + 8);
  *(undefined4 *)((int)param_1 + 8) = local_2a;
  *(long *)(iVar3 + 0xc) = param_1;
  if (param_2 == 0) {
    plStack_a = (long *)param_1._2_2_;
    uStack_e = (undefined *)CONCAT22((int)param_1 + 0x50,(undefined *)0x1000);
    iStack_10 = 0xccb;
    FUN_1000_480f();
    *(undefined1 *)((int)param_1 + 0x58) = 0;
  }
  else if (*(long *)((int)param_1 + 0x40) != param_2) {
    *(undefined1 *)((int)param_1 + 0x58) = 0;
  }
  *(long *)((int)local_2a + 0x40) = *(long *)((int)param_1 + 0x40) - param_2;
  *(long *)((int)param_1 + 0x40) = param_2;
  plStack_a = (long *)0x1000;
  uStack_e = (undefined *)CONCAT22(0xd16,(undefined *)uStack_e);
  uVar6 = FUN_1030_0ed2();
  local_2e = CONCAT22(in_DX,uVar6) + param_2;
  bVar1 = 0 < local_2e;
  if (bVar1) {
    local_2e = local_2e + -1;
  }
  local_32 = (ulong)bVar1;
  plStack_a = &local_36;
  uStack_e = (undefined *)local_2e;
  iStack_10 = *(undefined2 *)((int)param_1 + 0x14);
  uStack_12 = *(undefined2 *)((int)param_1 + 0x12);
  uStack_14 = 0x1000;
  uStack_16 = 0xd62;
  uStack_12 = FUN_1068_0b6d();
  uStack_14 = 0x1068;
  uStack_16 = 0xd6c;
  iStack_10 = in_DX;
  iVar3 = FUN_1068_14ba();
  local_3e = CONCAT22(in_DX,iVar3);
  if (local_36 + local_32 == *(long *)(iVar3 + 0x1d)) {
    plStack_a = (long *)0x1068;
    uStack_e = (undefined *)CONCAT22(0xd92,(undefined *)uStack_e);
    iVar3 = FUN_1068_0bf7();
    local_3a = CONCAT22(in_DX,iVar3);
    if (iVar3 != 0 || in_DX != 0) {
      local_3e = local_3a;
      local_36 = 0;
      goto LAB_1030_0db9;
    }
  }
  local_36 = local_36 + local_32;
LAB_1030_0db9:
  uVar6 = (undefined2)((ulong)local_2a >> 0x10);
  iVar3 = (int)local_2a;
  *(undefined4 *)(iVar3 + 0x12) = local_3e;
  *(long *)(iVar3 + 0x16) = local_36;
  iVar5 = (int)local_3e;
  uVar7 = (undefined2)((ulong)local_3e >> 0x10);
  if (0 < local_36) {
    *(undefined1 *)(iVar5 + 0x3d) = 0;
  }
  if (local_36 == 0) {
    *(undefined4 *)(iVar5 + 0x2d) = local_2a;
  }
  lVar4 = *(long *)(iVar5 + 0x1d) - local_36;
  for (local_46 = *(long *)(iVar3 + 0x40) - lVar4; 0 < local_46;
      local_46 = local_46 - *(long *)(iVar3 + 0x1d)) {
    plStack_a = (long *)0x1068;
    uStack_e = (undefined *)CONCAT22(0xe23,(undefined *)uStack_e);
    iVar3 = FUN_1068_0bf7();
    *(undefined4 *)(iVar3 + 0x2d) = local_2a;
  }
  if (local_46 == 0) {
    plStack_a = (long *)0x1068;
    uStack_e = (undefined *)CONCAT22(0xe65,(undefined *)uStack_e);
    uVar6 = FUN_1068_0bf7();
    lVar2 = CONCAT22((int)lVar4,uVar6);
    while (lVar2 != 0) {
      uVar6 = (undefined2)((ulong)lVar2 >> 0x10);
      if (*(long *)((int)lVar2 + 0x2d) != param_1) break;
      *(undefined4 *)((int)lVar2 + 0x2d) = local_2a;
      plStack_a = (long *)0x1068;
      uStack_e = (undefined *)CONCAT22(0xe8f,(undefined *)uStack_e);
      uVar6 = FUN_1068_0bf7();
      lVar2 = CONCAT22((int)lVar4,uVar6);
    }
  }
  uStack_e = (undefined *)0x10680eba;
  plStack_a = (long *)(int)param_1;
  FUN_1030_1f4f();
  *(undefined2 *)0x14 = local_26;
  return (undefined2)local_2a;
}



