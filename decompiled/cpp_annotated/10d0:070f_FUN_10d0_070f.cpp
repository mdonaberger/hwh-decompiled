//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:070f_FUN_10d0_070f.c
// Function: 10d0:070f_FUN_10d0_070f
// Address: 10d0:070f
// Segment: 10d0 - Code segment - Additional application functions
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

/* Function: FUN_10d0_070f at 10d0:070f */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10d0_070f(undefined4 *param_1,undefined2 *param_2)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined4 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1120_0e6c((undefined2 *)param_2,param_2._2_2_,(long)*(int *)*param_1);
  uVar2 = 0x11200747;
  iVar1 = FUN_1120_029c();
  if (iVar1 == 0) {
    FUN_1120_103c(*(undefined2 *)param_1,*(undefined2 *)((int)(undefined4 *)param_1 + 2),*param_2,
                  ((undefined2 *)param_2)[1],uVar2);
  }
  return;
}



