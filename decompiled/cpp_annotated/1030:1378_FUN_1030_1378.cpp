//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1030:1378_FUN_1030_1378.c
// Function: 1030:1378_FUN_1030_1378
// Address: 1030:1378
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

/* Function: FUN_1030_1378 at 1030:1378 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1030_1378(long param_1,long param_2,long param_3,long param_4)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int in_DX;
  // Register variable - x86 register passed by caller
  int iVar4;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 local_5a;
  long local_4a;
  undefined4 local_46;
  long local_42;
  undefined4 local_3e;
  long local_3a;
  long local_36;
  undefined4 local_32;
  undefined2 local_2e;
  int local_10;
  int local_e;
  int iVar9;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1138_0000();
  local_3a = param_1;
  while( true ) {
    uVar5 = (undefined2)((ulong)local_3a >> 0x10);
    iVar4 = (int)local_3a;
    if (param_2 <= *(long *)(iVar4 + 0x40)) break;
    param_2 = param_2 - *(long *)(iVar4 + 0x40);
    local_3a = *(long *)(iVar4 + 8);
  }
  if ((param_2 == 0) && (*(long *)(iVar4 + 0xc) != 0)) {
    local_3e = local_3a;
    local_3a = *(long *)(iVar4 + 0xc);
  }
  else if (param_2 < *(long *)(iVar4 + 0x40)) {
    iVar2 = FUN_1000_415e(0x59);
    iVar9 = in_DX;
    if (iVar2 != 0 || in_DX != 0) {
      iVar2 = (int)param_1;
      iVar9 = param_1._2_2_;
      FUN_1030_0557((int)param_1,param_1._2_2_);
      *(long *)0x10 = *(long *)0x10 + -2;
    }
    local_3e = CONCAT22(iVar9,iVar2);
    *(undefined4 *)(iVar2 + 8) = *(undefined4 *)(iVar4 + 8);
    in_DX = iVar9;
    if (*(long *)(iVar4 + 8) != 0) {
      uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 8) >> 0x10);
      iVar3 = (int)*(undefined4 *)(iVar4 + 8);
      *(int *)(iVar3 + 0xe) = iVar9;
      *(int *)(iVar3 + 0xc) = iVar2;
      in_DX = iVar2;
    }
    *(long *)(iVar4 + 8) = local_3e;
    *(long *)(iVar2 + 0xc) = local_3a;
    *(long *)(iVar2 + 0x40) = *(long *)(iVar4 + 0x40) - param_2;
    *(long *)(iVar4 + 0x40) = param_2;
    *(undefined1 *)(iVar4 + 0x58) = 0;
  }
  else {
    local_3e = *(long *)((int)param_1 + 8);
  }
  uVar5 = (undefined2)((ulong)local_3a >> 0x10);
  iVar4 = (int)local_3a;
  local_32 = *(long *)(iVar4 + 0x12);
  local_4a = *(long *)(iVar4 + 0x40) + param_4;
  local_42 = local_3a;
  local_36 = *(long *)(iVar4 + 0x16) + *(long *)(iVar4 + 0x40);
  while( true ) {
    uVar5 = (undefined2)((ulong)local_32 >> 0x10);
    iVar4 = (int)local_32;
    if ((local_36 <= *(long *)(iVar4 + 0x1d)) &&
       ((iVar2 = FUN_1068_0bf7(iVar4,uVar5), iVar2 == 0 && in_DX == 0 ||
        (*(long *)(iVar4 + 0x1d) != local_36)))) break;
    local_36 = local_36 - *(long *)(iVar4 + 0x1d);
    uVar5 = FUN_1068_0bf7(iVar4,uVar5);
    local_32 = CONCAT22(in_DX,uVar5);
  }
  while( true ) {
    iVar4 = (int)local_32;
    uVar5 = (undefined2)((ulong)local_32 >> 0x10);
    iVar2 = (int)param_3;
    uVar6 = (undefined2)((ulong)param_3 >> 0x10);
    iVar9 = (int)local_3e;
    uVar8 = (undefined2)((ulong)local_3e >> 0x10);
    if (param_4 < 1) break;
    if (*(long *)(iVar2 + 0x40) == -1) {
      iVar3 = FUN_1000_415e(0x59);
      local_e = in_DX;
      if (iVar3 != 0 || in_DX != 0) {
        FUN_1030_0557(iVar3,in_DX,iVar2,uVar6);
        // Register variable - x86 register passed by caller
        *(long *)0x10 = *(long *)0x10 + -2;
        local_e = in_DX;
      }
      local_46 = CONCAT22(local_e,iVar3);
      *(long *)(iVar3 + 0x40) = param_4;
LAB_1030_1652:
      param_4 = 0;
      in_DX = local_e;
    }
    else {
      if (param_4 < *(long *)(iVar2 + 0x40)) {
        iVar3 = FUN_1000_415e(0x59);
        local_10 = iVar3;
        local_e = in_DX;
        if (iVar3 != 0 || in_DX != 0) {
          local_e = 0x1000;
          local_10 = 0x161d;
          FUN_1030_0557(iVar3,in_DX,iVar2,uVar6);
          // Register variable - x86 register passed by caller
          *(long *)0x10 = *(long *)0x10 + -2;
        }
        local_46 = CONCAT22(local_e,local_10);
        *(long *)(local_10 + 0x40) = param_4;
        *(long *)(iVar2 + 0x40) = *(long *)(iVar2 + 0x40) - param_4;
        goto LAB_1030_1652;
      }
      local_46 = param_3;
      param_3 = *(long *)(iVar2 + 8);
      if (param_3 == 0) {
        *(long *)(iVar2 + 0x40) = param_4;
      }
      param_4 = param_4 - *(long *)(iVar2 + 0x40);
    }
    uVar6 = (undefined2)((ulong)local_46 >> 0x10);
    iVar2 = (int)local_46;
    *(long *)(iVar2 + 0x12) = local_32;
    *(long *)(iVar2 + 0x16) = local_36;
    uVar7 = (undefined2)((ulong)local_42 >> 0x10);
    if ((local_36 == 0) && ((local_42 == 0 || (*(long *)((int)local_42 + 0x40) != 0)))) {
      *(long *)(iVar4 + 0x2d) = local_46;
    }
    local_36 = local_36 + *(long *)(iVar2 + 0x40);
    while (local_32 != 0) {
      uVar5 = (undefined2)((ulong)local_32 >> 0x10);
      iVar4 = (int)local_32;
      if (local_36 <= *(long *)(iVar4 + 0x1d)) break;
      local_36 = local_36 - *(long *)(iVar4 + 0x1d);
      iVar4 = FUN_1068_0bf7(iVar4,uVar5);
      local_32 = CONCAT22(in_DX,iVar4);
      *(long *)(iVar4 + 0x2d) = local_46;
    }
    *(long *)(iVar2 + 8) = local_3e;
    *(long *)(iVar2 + 0xc) = local_42;
    if (local_42 != 0) {
      *(long *)((int)local_42 + 8) = local_46;
    }
    local_42 = local_46;
    if (local_3e != 0) {
      *(long *)(iVar9 + 0xc) = local_46;
    }
  }
  if (local_3e == 0) {
    if (0 < local_36) {
      uVar5 = FUN_1068_0bf7(iVar4,uVar5);
      local_32 = CONCAT22(in_DX,uVar5);
    }
    while (local_32 != 0) {
      uVar5 = (undefined2)((ulong)local_32 >> 0x10);
      iVar4 = (int)local_32;
      if (*(long *)(iVar4 + 0x2d) != param_1) break;
      *(long *)(iVar4 + 0x2d) = local_46;
      uVar5 = FUN_1068_0bf7(iVar4,uVar5);
      local_32 = CONCAT22(in_DX,uVar5);
    }
    goto LAB_1030_185c;
  }
  if (*(long *)(iVar4 + 0x1d) == local_36) {
    iVar3 = FUN_1068_0bf7(iVar4,uVar5);
    local_5a = CONCAT22(in_DX,iVar3);
    if (iVar3 == 0 && in_DX == 0) goto LAB_1030_178e;
    *(undefined4 *)(iVar9 + 0x12) = local_5a;
    *(undefined4 *)(iVar9 + 0x16) = 0;
  }
  else {
LAB_1030_178e:
    *(long *)(iVar9 + 0x12) = local_32;
    *(long *)(iVar9 + 0x16) = local_36;
  }
  if (0 < local_36) {
    uVar5 = FUN_1068_0bf7(iVar4,uVar5);
    local_32 = CONCAT22(in_DX,uVar5);
  }
  while (local_32 != 0) {
    uVar5 = (undefined2)((ulong)local_32 >> 0x10);
    iVar4 = (int)local_32;
    if (*(long *)(iVar4 + 0x2d) != param_1) break;
    *(long *)(iVar4 + 0x2d) = local_3e;
    uVar5 = FUN_1068_0bf7(iVar4,uVar5);
    local_32 = CONCAT22(in_DX,uVar5);
  }
LAB_1030_185c:
  if (param_3 != 0) {
    *(undefined4 *)(iVar2 + 0xc) = 0;
  }
  while (local_3a != 0) {
    uVar5 = (undefined2)((ulong)local_3a >> 0x10);
    iVar4 = (int)local_3a;
    if (local_4a <= *(long *)(iVar4 + 0x40)) break;
    cVar1 = FUN_1030_0f3e(iVar4,uVar5);
    if (cVar1 == '\0') {
      local_4a = local_4a - *(long *)(iVar4 + 0x40);
      local_3a = *(long *)(iVar4 + 8);
    }
  }
  *(undefined2 *)0x14 = local_2e;
  return iVar2;
}



