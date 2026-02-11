//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1118:101f_FUN_1118_101f.c
// Function: 1118:101f_FUN_1118_101f
// Address: 1118:101f
// Segment: 1118 - Unknown segment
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

/* Function: FUN_1118_101f at 1118:101f */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1118_101f(int param_1,int param_2,int param_3,int param_4,int param_5)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  local_8 = (int)(((long)(param_4 - param_5) * ((long)param_1 - (long)param_2)) /
                 (long)(param_2 - param_3)) + param_4;
  return local_8;
}



