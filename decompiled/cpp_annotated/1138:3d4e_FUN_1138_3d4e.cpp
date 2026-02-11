//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:3d4e_FUN_1138_3d4e.c
// Function: 1138:3d4e_FUN_1138_3d4e
// Address: 1138:3d4e
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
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

/* Function: FUN_1138_3d4e at 1138:3d4e */

void __stdcall16far FUN_1138_3d4e(undefined2 param_1)

{
  undefined2 *puVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  puVar1 = (undefined2 *)FUN_1138_3cc9(unaff_BP + 1);
  *puVar1 = param_1;
  return;
}



