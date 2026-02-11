//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:0290_FUN_1068_0290.c
// Function: 1068:0290_FUN_1068_0290
// Address: 1068:0290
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

/* Function: FUN_1068_0290 at 1068:0290 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_0290(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int in_DX;
  // Register variable - x86 register passed by caller
  int iVar3;
  int iVar4;
  int iVar5;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 local_46;
  undefined4 local_42;
  long local_3e;
  long local_3a;
  long local_36;
  long local_32;
  undefined2 local_2e;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1138_0000();
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(char *)(iVar3 + 0x18) == '\0') {
    iVar4 = FUN_1000_415e();
    iVar1 = iVar4;
    iVar5 = in_DX;
    if (iVar4 != 0 || in_DX != 0) {
      iVar5 = 0x1000;
      iVar1 = 1099;
      FUN_1068_0000(iVar4,in_DX);
      // Register variable - x86 register passed by caller
      *(long *)0x10 = *(long *)0x10 + -2;
    }
    local_42 = CONCAT22(iVar5,iVar1);
    iVar4 = iVar5;
    iVar2 = FUN_1000_415e();
    if (iVar2 != 0 || iVar4 != 0) {
      FUN_1068_0000(iVar2,iVar4);
      *(long *)0x10 = *(long *)0x10 + -2;
    }
    local_46 = CONCAT22(iVar4,iVar2);
    *(undefined1 *)(iVar2 + 0x18) = 1;
    *(undefined1 *)(iVar1 + 0x18) = 1;
    *(undefined4 *)(iVar2 + 8) = param_1;
    *(undefined4 *)(iVar1 + 8) = param_1;
    local_32 = *(long *)(iVar3 + 0x14);
    *(undefined4 *)(iVar1 + 0x14) = *(undefined4 *)(iVar3 + 0x14);
    *(undefined4 *)(iVar3 + 0x14) = local_42;
    *(undefined4 *)(iVar1 + 0x10) = local_46;
    *(undefined4 *)(iVar2 + 0xc) = local_42;
    *(undefined4 *)(iVar1 + 0x19) = 2;
    *(long *)(iVar2 + 0x19) = *(long *)(iVar3 + 0x19) + -2;
    *(undefined4 *)(iVar3 + 0x19) = 2;
    for (local_36 = 0; iVar3 = (int)local_32, uVar6 = (undefined2)((ulong)local_32 >> 0x10),
        local_36 < 2; local_36 = local_36 + 1) {
      *(undefined4 *)(iVar3 + 8) = local_42;
      *(long *)(iVar1 + 0x1d) = *(long *)(iVar1 + 0x1d) + *(long *)(iVar3 + 0x1d);
      *(long *)(iVar1 + 0x21) = *(long *)(iVar1 + 0x21) + *(long *)(iVar3 + 0x21);
      local_32 = *(long *)(iVar3 + 0x10);
    }
    uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0xc) >> 0x10);
    iVar1 = (int)*(undefined4 *)(iVar3 + 0xc);
    *(undefined2 *)(iVar1 + 0x12) = 0;
    *(undefined2 *)(iVar1 + 0x10) = 0;
    *(undefined4 *)(iVar3 + 0xc) = 0;
    *(long *)(iVar2 + 0x14) = local_32;
    while (local_32 != 0) {
      uVar6 = (undefined2)((ulong)local_32 >> 0x10);
      iVar3 = (int)local_32;
      *(undefined4 *)(iVar3 + 8) = local_46;
      *(long *)(iVar2 + 0x1d) = *(long *)(iVar2 + 0x1d) + *(long *)(iVar3 + 0x1d);
      *(long *)(iVar2 + 0x21) = *(long *)(iVar2 + 0x21) + *(long *)(iVar3 + 0x21);
      local_32 = *(long *)(iVar3 + 0x10);
    }
  }
  else {
    iVar1 = FUN_1000_415e();
    if (iVar1 != 0 || in_DX != 0) {
      FUN_1068_0000();
      *(long *)0x10 = *(long *)0x10 + -2;
    }
    local_42 = CONCAT22(in_DX,iVar1);
    *(undefined1 *)(iVar1 + 0x18) = 1;
    local_32 = *(long *)(iVar3 + 0x14);
    for (local_36 = 0; iVar5 = (int)local_32, uVar8 = (undefined2)((ulong)local_32 >> 0x10),
        local_36 < 2; local_36 = local_36 + 1) {
      local_32 = *(long *)(iVar5 + 0x10);
    }
    *(long *)(iVar1 + 0x19) = *(long *)(iVar3 + 0x19) + -2;
    *(undefined4 *)(iVar3 + 0x19) = 2;
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0xc) >> 0x10);
    iVar4 = (int)*(undefined4 *)(iVar5 + 0xc);
    *(undefined2 *)(iVar4 + 0x12) = 0;
    *(undefined2 *)(iVar4 + 0x10) = 0;
    *(undefined4 *)(iVar5 + 0xc) = 0;
    local_3a = *(long *)(iVar3 + 0x1d);
    local_3e = *(long *)(iVar3 + 0x21);
    *(long *)(iVar1 + 0x14) = local_32;
    while (local_32 != 0) {
      uVar8 = (undefined2)((ulong)local_32 >> 0x10);
      iVar5 = (int)local_32;
      local_3a = local_3a - *(long *)(iVar5 + 0x1d);
      *(long *)(iVar1 + 0x1d) = *(long *)(iVar1 + 0x1d) + *(long *)(iVar5 + 0x1d);
      local_3e = local_3e - *(long *)(iVar5 + 0x21);
      *(long *)(iVar1 + 0x21) = *(long *)(iVar1 + 0x21) + *(long *)(iVar5 + 0x21);
      *(undefined4 *)(iVar5 + 8) = local_42;
      local_32 = *(long *)(iVar5 + 0x10);
    }
    FUN_1068_17b8(iVar3,uVar6,local_3a);
    FUN_1068_1818(iVar3,uVar6,local_3e);
    FUN_1068_0f9a(iVar3,uVar6,iVar1,in_DX);
    // Register variable - x86 register passed by caller
  }
  *(undefined2 *)0x14 = local_2e;
  return;
}



