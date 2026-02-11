//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:4e4e_FUN_1068_4e4e.c
// Function: 1068:4e4e_FUN_1068_4e4e
// Address: 1068:4e4e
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

/* Function: FUN_1068_4e4e at 1068:4e4e */

int __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1068_4e4e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             int param_5,int param_6,int param_7,int param_8)

{
  undefined4 *puVar1;
  int iVar2;
  long lVar3;
  ulong in_EDX;
  // Register variable - x86 register passed by caller
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  int unaff_SS;
  // Register variable - x86 register passed by caller
  long local_3a;
  long local_36;
  long local_32;
  long local_2e;
  long local_2a;
  undefined4 local_26;
  undefined4 local_22;
  undefined4 local_1e;
  int local_16;
  undefined2 uStack_14;
  int local_12;
  int iStack_10;
  undefined4 local_e;
  undefined2 uStack_a;
  long lVar9;
  
  FUN_1000_41cb();
  local_36 = -10000;
  local_3a = -10000;
  local_2e = -10000;
  local_32 = -10000;
  local_2a = -10000;
  local_26 = 0xffffd8f0;
  FUN_1068_138a();
  uVar8 = 0x1030;
  local_16 = FUN_1030_0ed2();
  iVar4 = param_5;
  local_1e = (long)param_6;
  local_22 = (long)param_8;
  uStack_a = &local_3a;
  lVar3 = CONCAT22(0x4ef7,(int)in_EDX);
  FUN_1068_1980();
  if (*(long *)(unaff_SS + 0xc) == 0) {
    uStack_a = (long *)0x1030;
    iVar2 = FUN_1068_0d30();
  }
  else {
    in_EDX = (ulong)*(uint *)(unaff_SS + 0xe);
    iVar2 = *(int *)(unaff_SS + 0xc);
  }
  lVar9 = CONCAT22(1,unaff_SS);
  if ((iVar2 == 0 && (int)in_EDX == 0) && (local_3a != -10000)) {
    param_5 = param_5 + (int)local_3a;
  }
  while( true ) {
    local_12 = (int)((ulong)lVar3 >> 0x10);
    uStack_14 = (undefined2)lVar3;
    iVar2 = (int)in_EDX;
    if (lVar9 == 0) break;
    uVar7 = (undefined2)((ulong)lVar9 >> 0x10);
    iVar5 = (int)lVar9;
    if (((long)(param_7 - param_5) < *(long *)(iVar5 + 0x21)) && (uStack_a._1_1_ == '\0')) break;
    if (local_32 == -10000) {
      param_6 = 0;
    }
    else {
      param_6 = (int)local_32;
    }
    param_6 = param_6 + (int)local_1e;
    if (*(long *)(iVar5 + 0xc) == 0) {
      iVar4 = FUN_1068_0d30();
    }
    else {
      iVar2 = *(int *)(iVar5 + 0xe);
      iVar4 = *(int *)(iVar5 + 0xc);
    }
    if ((iVar4 == 0 && iVar2 == 0) && (local_2a != -10000)) {
      param_6 = param_6 + (int)local_2a;
    }
    if (local_2e == -10000) {
      param_8 = 0;
    }
    else {
      param_8 = (int)local_2e;
    }
    param_8 = (int)local_22 - param_8;
    uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x1d) >> 0x10);
    iVar4 = (int)*(undefined4 *)(iVar5 + 0x1d);
    if (*(long *)(iVar4 + 0x43) == 0) {
      uVar7 = 0;
    }
    else {
      uVar7 = *(undefined2 *)*(undefined4 *)(iVar4 + 0x43);
    }
    iStack_10 = iVar4 + 0x35;
    local_e = CONCAT22(uVar7,uVar6);
    in_EDX = local_e - CONCAT22(uStack_14,local_16);
    lVar3 = *(long *)(local_12 + 0x40) - in_EDX;
    local_1e = CONCAT22(&param_5,param_4);
    local_22 = CONCAT22(param_3,uVar8);
    uVar8 = 0x1090;
    local_26 = CONCAT22(0x4ffd,(undefined2)local_26);
    FUN_1090_18c2();
    param_5 = param_5 + *(int *)(iVar4 + 0x21);
    if (*(long *)(iVar4 + 0x10) == 0) {
      local_e = CONCAT22(0x5030,uVar6);
      iVar2 = FUN_1068_0c92();
    }
    else {
      in_EDX = (ulong)*(uint *)(iVar4 + 0x12);
      iVar2 = *(int *)(iVar4 + 0x10);
    }
    if ((iVar2 == 0 && (int)in_EDX == 0) && (local_36 != -10000)) {
      param_5 = param_5 + (int)local_36;
    }
    local_16 = iStack_10;
    while( true ) {
      local_12 = (int)((ulong)lVar3 >> 0x10);
      uStack_14 = (undefined2)lVar3;
      if ((*(long *)(local_12 + 8) == 0) ||
         (local_e + *(long *)(iVar4 + 0x1d) <
          *(long *)(local_12 + 0x40) + CONCAT22(uStack_14,local_16))) break;
      lVar3 = CONCAT22(uStack_14,local_16) + *(long *)(local_12 + 0x40);
      local_16 = (int)lVar3;
      uStack_14 = (undefined2)((ulong)lVar3 >> 0x10);
      puVar1 = (undefined4 *)(local_12 + 8);
      local_12 = (int)*puVar1;
      lVar3 = CONCAT22(local_12,uStack_14);
      iStack_10 = (int)((ulong)*puVar1 >> 0x10);
    }
    uStack_a = (long *)0x1090;
    uVar7 = FUN_1068_0bf7();
    lVar9 = 0;
    iVar4 = unaff_SS;
    if (CONCAT22((int)in_EDX,uVar7) != 0) {
      uStack_a = &local_3a;
      FUN_1068_1980();
      if (*(long *)(unaff_SS + 0xc) == 0) {
        uStack_a = (long *)0x1090;
        iVar2 = FUN_1068_0d30();
      }
      else {
        in_EDX = (ulong)*(uint *)(unaff_SS + 0xe);
        iVar2 = *(int *)(unaff_SS + 0xc);
      }
      lVar9 = CONCAT22(1,unaff_SS);
      lVar3 = CONCAT22(0x50b5,uStack_14);
      if ((iVar2 == 0 && (int)in_EDX == 0) &&
         (lVar3 = CONCAT22(0x50b5,uStack_14), local_3a != -10000)) {
        param_5 = param_5 + (int)local_3a;
        lVar3 = CONCAT22(0x50b5,uStack_14);
      }
    }
  }
  return param_5 - iVar4;
}



