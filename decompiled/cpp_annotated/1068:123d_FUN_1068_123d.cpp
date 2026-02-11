//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:123d_FUN_1068_123d.c
// Function: 1068:123d_FUN_1068_123d
// Address: 1068:123d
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

/* Function: FUN_1068_123d at 1068:123d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_123d(undefined4 param_1)

{
  long *plVar1;
  long lVar2;
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined2 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1030_0000((int)param_1,param_1._2_2_);
  if (*(long *)((int)param_1 + 8) != 0) {
    uVar4 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 8) >> 0x10);
    iVar3 = (int)*(undefined4 *)((int)param_1 + 8);
    if ((*(int *)(iVar3 + 0x16) == param_1._2_2_) && (*(int *)(iVar3 + 0x14) == (int)param_1)) {
      uVar4 = *(undefined2 *)((int)param_1 + 0x10);
      uVar5 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 8) >> 0x10);
      iVar3 = (int)*(undefined4 *)((int)param_1 + 8);
      *(undefined2 *)(iVar3 + 0x16) = *(undefined2 *)((int)param_1 + 0x12);
      *(undefined2 *)(iVar3 + 0x14) = uVar4;
    }
    plVar1 = (long *)((int)*(undefined4 *)((int)param_1 + 8) + 0x19);
    *plVar1 = *plVar1 + -1;
  }
  lVar2 = *(long *)((int)param_1 + 8);
  while (lVar2 != 0) {
    uVar4 = (undefined2)((ulong)lVar2 >> 0x10);
    iVar3 = (int)lVar2;
    *(long *)(iVar3 + 0x1d) = *(long *)(iVar3 + 0x1d) - *(long *)((int)param_1 + 0x1d);
    *(long *)(iVar3 + 0x21) = *(long *)(iVar3 + 0x21) - *(long *)((int)param_1 + 0x21);
    lVar2 = *(long *)(iVar3 + 8);
  }
  if (*(long *)((int)param_1 + 0x10) != 0) {
    uVar4 = *(undefined2 *)((int)param_1 + 0xc);
    uVar5 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 0x10) >> 0x10);
    iVar3 = (int)*(undefined4 *)((int)param_1 + 0x10);
    *(undefined2 *)(iVar3 + 0xe) = *(undefined2 *)((int)param_1 + 0xe);
    *(undefined2 *)(iVar3 + 0xc) = uVar4;
  }
  if (*(long *)((int)param_1 + 0xc) != 0) {
    uVar4 = *(undefined2 *)((int)param_1 + 0x10);
    uVar5 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 0xc) >> 0x10);
    iVar3 = (int)*(undefined4 *)((int)param_1 + 0xc);
    *(undefined2 *)(iVar3 + 0x12) = *(undefined2 *)((int)param_1 + 0x12);
    *(undefined2 *)(iVar3 + 0x10) = uVar4;
  }
  if (((*(long *)((int)param_1 + 8) != 0) &&
      (*(char *)((int)*(undefined4 *)((int)param_1 + 8) + 0x18) != '\0')) &&
     (*(long *)((int)*(undefined4 *)((int)param_1 + 8) + 0x19) < 3)) {
    FUN_1068_0623(*(undefined2 *)((int)param_1 + 8),*(undefined2 *)((int)param_1 + 10));
  }
  *(undefined4 *)((int)param_1 + 0x10) = 0;
  *(undefined4 *)((int)param_1 + 0xc) = 0;
  *(undefined4 *)((int)param_1 + 8) = 0;
  return;
}



