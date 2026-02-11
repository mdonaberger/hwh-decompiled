//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:138a_FUN_1068_138a.c
// Function: 1068:138a_FUN_1068_138a
// Address: 1068:138a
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

/* Function: FUN_1068_138a at 1068:138a */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_138a(long param_1)

{
  uint uVar1;
  ulong uVar2;
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined2 uVar5;
  undefined4 local_c;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(long *)(iVar3 + 8) == 0) {
    uVar2 = 0;
  }
  else {
    uVar1 = FUN_1068_138a(*(undefined2 *)(iVar3 + 8),*(undefined2 *)(iVar3 + 10));
    uVar2 = (ulong)uVar1;
  }
  uVar5 = (undefined2)uVar2;
  if (*(long *)(iVar3 + 8) != 0) {
    uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 8) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar3 + 8);
    for (local_c = CONCAT22(*(undefined2 *)(iVar3 + 0x16),*(undefined2 *)(iVar3 + 0x14));
        uVar5 = (undefined2)uVar2, local_c != param_1; local_c = *(long *)((int)local_c + 0x10)) {
      uVar4 = (undefined2)((ulong)local_c >> 0x10);
      uVar2 = uVar2 + *(long *)((int)local_c + 0x1d);
    }
  }
  return uVar5;
}



