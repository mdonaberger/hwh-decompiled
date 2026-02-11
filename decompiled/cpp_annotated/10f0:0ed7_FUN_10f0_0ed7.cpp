//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:0ed7_FUN_10f0_0ed7.c
// Function: 10f0:0ed7_FUN_10f0_0ed7
// Address: 10f0:0ed7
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

/* Function: FUN_10f0_0ed7 at 10f0:0ed7 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_0ed7(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 *puVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  puVar1 = (undefined4 *)*(undefined4 *)(iVar2 + 0x40);
  FUN_1038_022a();
  FUN_10f0_0dda(iVar2,uVar3,param_2,param_3,
                (long)*(int *)(iVar2 + 0x50) * (long)*(int *)((int)*puVar1 + 4));
  return;
}



