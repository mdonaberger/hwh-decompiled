//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1018:15f9_FUN_1018_15f9.c
// Function: 1018:15f9_FUN_1018_15f9
// Address: 1018:15f9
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

/* Function: FUN_1018_15f9 at 1018:15f9 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1018_15f9(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 unaff_CS;
  // Register variable - x86 register passed by caller
  undefined2 local_8;
  
  _local_8 = CONCAT22(unaff_CS,0x160b);
  FUN_1000_41cb();
  _local_8 = CONCAT22(param_3,param_2);
  FUN_1018_13a3(&local_8);
  _local_8 = param_1;
  FUN_10a0_1873();
  local_8 = param_2;
  FUN_1018_1406(&local_8);
  return param_3;
}



