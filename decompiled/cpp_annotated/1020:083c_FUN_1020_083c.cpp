//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:083c_FUN_1020_083c.c
// Function: 1020:083c_FUN_1020_083c
// Address: 1020:083c
// Segment: 1020 - Code segment - Additional application functions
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

/* Function: FUN_1020_083c at 1020:083c */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_083c(undefined4 param_1,int param_2,int param_3,int param_4)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (((*(int *)*(undefined4 *)(iVar2 + 0x14) != param_2) || (*(int *)(iVar2 + 0x1a) != param_3)) ||
     (*(int *)(iVar2 + 0x18) != param_4)) {
    FUN_1020_0779(iVar2,uVar3);
    uVar1 = FUN_10f0_2a0f(param_2);
    *(undefined2 *)(iVar2 + 0x16) = in_DX;
    *(undefined2 *)(iVar2 + 0x14) = uVar1;
    *(int *)(iVar2 + 0x1a) = param_3;
    *(int *)(iVar2 + 0x18) = param_4;
  }
  return;
}



