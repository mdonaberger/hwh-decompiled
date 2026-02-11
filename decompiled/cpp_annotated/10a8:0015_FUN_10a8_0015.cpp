//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:0015_FUN_10a8_0015.c
// Function: 10a8:0015_FUN_10a8_0015
// Address: 10a8:0015
// Segment: 10a8 - Unknown segment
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

/* Function: FUN_10a8_0015 at 10a8:0015 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_0015(undefined4 param_1,int param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if ((0 < param_2) && (*(char *)(param_2 + (int)param_1 + -1) == '\\')) {
    param_2 = param_2 + -1;
    *(undefined1 *)((int)param_1 + param_2) = 0;
  }
  return param_2;
}



