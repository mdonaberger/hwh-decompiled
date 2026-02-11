//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:3e52_FUN_10f0_3e52.c
// Function: 10f0:3e52_FUN_10f0_3e52
// Address: 10f0:3e52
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

/* Function: FUN_10f0_3e52 at 10f0:3e52 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_3e52(undefined4 param_1,int param_2,int param_3,int *param_4)

{
  int iVar1;
  int *piVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  piVar2 = (int *)param_4;
  piVar2[1] = *(int *)(iVar1 + 0x16) + param_3;
  *param_4 = *(int *)(iVar1 + 0x14) + param_2;
  if (*(int *)(iVar1 + 0x1a) == 0) {
    piVar2[3] = piVar2[1] + *(int *)(iVar1 + 0x10);
    iVar1 = *(int *)(iVar1 + 0xc);
  }
  else {
    piVar2[3] = piVar2[1] + *(int *)(iVar1 + 0x1a);
    iVar1 = *(int *)(iVar1 + 0x18);
  }
  piVar2[2] = iVar1 + *param_4;
  return;
}



