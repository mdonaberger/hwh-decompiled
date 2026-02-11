//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:2657_FUN_10f0_2657.c
// Function: 10f0:2657_FUN_10f0_2657
// Address: 10f0:2657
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

/* Function: FUN_10f0_2657 at 10f0:2657 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_2657(undefined4 param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10f0_24fd((int)param_1,param_1._2_2_);
  *(undefined4 *)((int)param_1 + 0x40) = 0;
  *(undefined1 *)((int)param_1 + 2) = 2;
  return;
}



