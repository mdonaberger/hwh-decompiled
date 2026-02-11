//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a0:03ab_FUN_10a0_03ab.c
// Function: 10a0:03ab_FUN_10a0_03ab
// Address: 10a0:03ab
// Segment: 10a0 - Code segment - Additional application functions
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

/* Function: FUN_10a0_03ab at 10a0:03ab */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a0_03ab(undefined2 param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10e0_0cc1();
  FUN_1018_14d8(0x38306d49,param_1);
  uVar1 = 0x3de;
  FUN_10e0_0cc1();
  return uVar1;
}



