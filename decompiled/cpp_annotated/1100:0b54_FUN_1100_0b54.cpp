//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1100:0b54_FUN_1100_0b54.c
// Function: 1100:0b54_FUN_1100_0b54
// Address: 1100:0b54
// Segment: 1100 - Unknown segment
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

/* Function: FUN_1100_0b54 at 1100:0b54 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1100_0b54(int *param_1,int *param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  return ((((int *)param_1)[2] + *param_1) - (((int *)param_2)[2] - *param_2)) / 2;
}



