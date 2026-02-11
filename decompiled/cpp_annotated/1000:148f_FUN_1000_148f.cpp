//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:148f_FUN_1000_148f.c
// Function: 1000:148f_FUN_1000_148f
// Address: 1000:148f
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Sort function - Sorts data arrays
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

/* Function: FUN_1000_148f at 1000:148f */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1000_148f(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1000_1436(param_3,param_4,param_1,param_2,param_5);
  return param_1;
}



