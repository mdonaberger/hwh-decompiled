//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:0f6c_FUN_10a8_0f6c.c
// Function: 10a8:0f6c_FUN_10a8_0f6c
// Address: 10a8:0f6c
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

/* Function: FUN_10a8_0f6c at 10a8:0f6c */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_0f6c(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 **local_8;
  
  local_8 = (undefined2 **)0xf7e;
  FUN_1000_41cb();
  local_8 = &local_8;
  FUN_1038_0323(param_1,&stack0xfffa);
  FUN_10a0_1bf7(param_2,param_3);
  return;
}



