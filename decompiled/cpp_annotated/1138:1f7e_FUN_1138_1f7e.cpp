//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:1f7e_FUN_1138_1f7e.c
// Function: 1138:1f7e_FUN_1138_1f7e
// Address: 1138:1f7e
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Audio initialization - Initializes audio system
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

/* Function: FUN_1138_1f7e at 1138:1f7e */

void __cdecl16near  // Near call - same segment (16-bit)
FUN_1138_1f7e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  undefined2 local_20;
  
  FUN_1138_3cdd();
  FUN_1138_124c(param_1,param_2,param_3,param_4,param_5,param_6,param_7,1);
  FUN_1138_3d4e(local_20);
  return;
}



