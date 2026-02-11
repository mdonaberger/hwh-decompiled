//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:21e9_FUN_1020_21e9.c
// Function: 1020:21e9_FUN_1020_21e9
// Address: 1020:21e9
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

/* Function: FUN_1020_21e9 at 1020:21e9 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_21e9(long *param_1,long *param_2)

{
  long lVar1;
  long *plVar2;
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined2 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  plVar2 = (long *)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if ((long *)*param_2 == param_1) {
    lVar1 = plVar2[1];
    uVar5 = (undefined2)((ulong)*param_1 >> 0x10);
    iVar3 = (int)*param_1;
    *(undefined2 *)(iVar3 + 6) = *(undefined2 *)((int)plVar2 + 6);
    *(undefined2 *)(iVar3 + 4) = (int)lVar1;
    *(long *)plVar2[1] = *param_1;
    *param_2 = *param_1;
  }
  else {
    lVar1 = plVar2[1];
    uVar5 = (undefined2)((ulong)*param_1 >> 0x10);
    iVar3 = (int)*param_1;
    *(undefined2 *)(iVar3 + 6) = *(undefined2 *)((int)plVar2 + 6);
    *(undefined2 *)(iVar3 + 4) = (int)lVar1;
    *(long *)plVar2[1] = *param_1;
  }
  return;
}



