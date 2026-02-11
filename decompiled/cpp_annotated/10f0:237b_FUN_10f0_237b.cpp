//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:237b_FUN_10f0_237b.c
// Function: 10f0:237b_FUN_10f0_237b
// Address: 10f0:237b
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_237b at 10f0:237b */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_237b(undefined4 param_1,long *param_2)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  long lVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1020_0000();
  lVar3 = CONCAT22(in_DX,uVar1);
  iVar2 = (int)param_1;
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 == (long *)0x0) {
    *(undefined4 *)(iVar2 + 0x34) = 0;
    *(undefined4 *)(iVar2 + 0x30) = 0;
    if ((*(long *)(iVar2 + 0x2c) != lVar3) || (*(long *)(iVar2 + 0x38) < *(long *)(iVar2 + 0xc))) {
      *(undefined4 *)(iVar2 + 0x38) = *(undefined4 *)(iVar2 + 0xc);
    }
    *(undefined4 *)(iVar2 + 0x3c) = *(undefined4 *)(iVar2 + 0x10);
  }
  else if (*(long *)(iVar2 + 0x2c) == lVar3) {
    if (*param_2 < *(long *)(iVar2 + 0x30)) {
      *(long *)(iVar2 + 0x30) = *param_2;
    }
    if (((long *)param_2)[1] < *(long *)(iVar2 + 0x34)) {
      *(long *)(iVar2 + 0x34) = ((long *)param_2)[1];
    }
    if (*(long *)(iVar2 + 0x3c) < ((long *)param_2)[3]) {
      *(long *)(iVar2 + 0x3c) = ((long *)param_2)[3];
    }
    if (*(long *)(iVar2 + 0x38) < ((long *)param_2)[2]) {
      *(long *)(iVar2 + 0x38) = ((long *)param_2)[2];
    }
  }
  else {
    lVar3 = CONCAT22(uVar1,iVar2 + 0x30);
    FUN_1000_480f((long *)param_2,param_2._2_2_,iVar2 + 0x30,uVar1);
  }
  *(long *)(iVar2 + 0x2c) = lVar3;
  return;
}



