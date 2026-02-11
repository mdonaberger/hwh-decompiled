//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:10a6_FUN_1068_10a6.c
// Function: 1068:10a6_FUN_1068_10a6
// Address: 1068:10a6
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

/* Function: FUN_1068_10a6 at 1068:10a6 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_10a6(undefined4 param_1)

{
  int iVar1;
  int in_DX;
  // Register variable - x86 register passed by caller
  int iVar2;
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 local_2a;
  undefined2 local_26;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1138_0000();
  iVar1 = FUN_1000_415e(0x47);
  if (iVar1 != 0 || in_DX != 0) {
    FUN_1068_0000();
    *(long *)0x10 = *(long *)0x10 + -2;
  }
  local_2a = CONCAT22(in_DX,iVar1);
  *(undefined4 *)(iVar1 + 8) = param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(undefined4 *)(iVar1 + 0x10) = *(undefined4 *)(iVar2 + 0x14);
  if (*(long *)(iVar2 + 0x14) != 0) {
    uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x14) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar2 + 0x14);
    *(int *)(iVar3 + 0xe) = in_DX;
    *(int *)(iVar3 + 0xc) = iVar1;
  }
  *(undefined4 *)(iVar2 + 0x14) = local_2a;
  *(long *)(iVar2 + 0x19) = *(long *)(iVar2 + 0x19) + 1;
  if (3 < *(long *)(iVar2 + 0x19)) {
    FUN_1068_0290(iVar2,uVar4);
  }
  *(undefined2 *)0x14 = local_26;
  return iVar1;
}



