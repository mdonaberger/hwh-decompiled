//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:438f_FUN_10f0_438f.c
// Function: 10f0:438f_FUN_10f0_438f
// Address: 10f0:438f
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

/* Function: FUN_10f0_438f at 10f0:438f */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_438f(undefined4 param_1,int param_2,int param_3,long *param_4)

{
  long *plVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  plVar1 = (long *)param_4;
  plVar1[1] = (long)param_2;
  *param_4 = (long)param_3;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  plVar1[3] = plVar1[1] + *(long *)(iVar2 + 0x10);
  plVar1[2] = *param_4 + *(long *)(iVar2 + 0xc);
  if (*(int *)(iVar2 + 0x1a) != 0) {
    FUN_10f0_4116(plVar1,uVar3,-*(long *)(iVar2 + 0x20),-*(long *)(iVar2 + 0x1c));
  }
  return;
}



