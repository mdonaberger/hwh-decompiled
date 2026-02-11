//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1018:152b_FUN_1018_152b.c
// Function: 1018:152b_FUN_1018_152b
// Address: 1018:152b
// Segment: 1018 - Unknown segment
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

/* Function: FUN_1018_152b at 1018:152b */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1018_152b(undefined4 param_1,undefined2 param_2,undefined4 param_3)

{
  FUN_1000_41cb();
  FUN_1018_13a3(&stack0xfff6);
  FUN_10c0_134c(param_1);
  FUN_1018_1406(&stack0xfff6);
  return param_3._2_2_;
}



