//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:06c8_FUN_10a8_06c8.c
// Function: 10a8:06c8_FUN_10a8_06c8
// Address: 10a8:06c8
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

/* Function: FUN_10a8_06c8 at 10a8:06c8 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_06c8(undefined2 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1120_1349(param_1,param_2);
  FUN_1038_0289(uVar1);
  return uVar1;
}



