//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:1498_FUN_1120_1498.c
// Function: 1120:1498_FUN_1120_1498
// Address: 1120:1498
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

/* Function: FUN_1120_1498 at 1120:1498 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_1498(undefined4 param_1,undefined1 *param_2)

{
  undefined1 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1000_32f7((int)param_1,(int)((ulong)param_1 >> 0x10),0x3bf8);
  uVar1 = FUN_1000_15dc((int)param_1);
  *param_2 = uVar1;
  return;
}



