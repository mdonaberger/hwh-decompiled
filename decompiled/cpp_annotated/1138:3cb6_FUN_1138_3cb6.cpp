//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:3cb6_FUN_1138_3cb6.c
// Function: 1138:3cb6_FUN_1138_3cb6
// Address: 1138:3cb6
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

/* Function: FUN_1138_3cb6 at 1138:3cb6 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1138_3cb6(void)

{
  undefined2 *puVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  
  puVar1 = (undefined2 *)FUN_1000_1b2b();
  return *puVar1;
}



