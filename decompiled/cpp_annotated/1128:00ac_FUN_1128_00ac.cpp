//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:00ac_FUN_1128_00ac.c
// Function: 1128:00ac_FUN_1128_00ac
// Address: 1128:00ac
// Segment: 1128 - Code segment - Additional system functions
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1128_00ac at 1128:00ac */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_00ac(undefined4 *param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if ((*(int *)*param_1 == 0x7fff) && (*(int *)((int)*param_1 + 10) != 0)) {
    DELETEOBJECT();
  }
  FUN_1120_0e6c((undefined4 *)param_1,param_1._2_2_,10);
  *(undefined2 *)*param_1 = 10;
  return;
}



