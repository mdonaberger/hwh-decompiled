//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:42f3_FUN_10f0_42f3.c
// Function: 10f0:42f3_FUN_10f0_42f3
// Address: 10f0:42f3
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

/* Function: FUN_10f0_42f3 at 10f0:42f3 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_42f3(undefined4 param_1,int param_2,int param_3,int *param_4)

{
  int *piVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  piVar1 = (int *)param_4;
  piVar1[1] = param_2;
  *param_4 = param_3;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  piVar1[3] = piVar1[1] + *(int *)(iVar2 + 0x10);
  piVar1[2] = *(int *)(iVar2 + 0xc) + *param_4;
  if (*(int *)(iVar2 + 0x1a) != 0) {
    FUN_1118_0cfe(piVar1,uVar3,-*(int *)(iVar2 + 0x20),-*(int *)(iVar2 + 0x1c));
  }
  return;
}



