//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1030:08a7_FUN_1030_08a7.c
// Function: 1030:08a7_FUN_1030_08a7
// Address: 1030:08a7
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

/* Function: FUN_1030_08a7 at 1030:08a7 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1030_08a7(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1030_0000((int)param_1,param_1._2_2_);
  if (*(long *)((int)param_1 + 8) != 0) {
    uVar1 = *(undefined2 *)((int)param_1 + 0xc);
    uVar3 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 8) >> 0x10);
    iVar2 = (int)*(undefined4 *)((int)param_1 + 8);
    *(undefined2 *)(iVar2 + 0xe) = *(undefined2 *)((int)param_1 + 0xe);
    *(undefined2 *)(iVar2 + 0xc) = uVar1;
  }
  if (*(long *)((int)param_1 + 0xc) != 0) {
    uVar1 = *(undefined2 *)((int)param_1 + 8);
    uVar3 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 0xc) >> 0x10);
    iVar2 = (int)*(undefined4 *)((int)param_1 + 0xc);
    *(undefined2 *)(iVar2 + 10) = *(undefined2 *)((int)param_1 + 10);
    *(undefined2 *)(iVar2 + 8) = uVar1;
  }
  *(undefined4 *)((int)param_1 + 0xc) = 0;
  *(undefined4 *)((int)param_1 + 8) = 0;
  return;
}



