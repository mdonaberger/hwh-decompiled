//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:0f03_FUN_10d0_0f03.c
// Function: 10d0:0f03_FUN_10d0_0f03
// Address: 10d0:0f03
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

/* Function: FUN_10d0_0f03 at 10d0:0f03 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_10d0_0f03(int *param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if ((param_1 != (int *)0x0) && (10 < **(int **)param_1)) {
    FUN_1120_0ffb((int *)param_1,param_1._2_2_);
    return *param_1 + 10;
  }
  return 0;
}



