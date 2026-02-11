//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:0ddd_FUN_1120_0ddd.c
// Function: 1120:0ddd_FUN_1120_0ddd
// Address: 1120:0ddd
// Segment: 1120 - Code segment - Additional system functions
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

/* Function: FUN_1120_0ddd at 1120:0ddd */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_0ddd(long *param_1)

{
  char cVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  cVar1 = FUN_1120_070f((long *)param_1,param_1._2_2_);
  if (cVar1 != '\0') {
    if ((*param_1 != -1) && (*param_1 != 0)) {
      FUN_1120_0833((int)*param_1,*(undefined2 *)((int)(long *)param_1 + 2));
    }
    *param_1 = -1;
  }
  return;
}



