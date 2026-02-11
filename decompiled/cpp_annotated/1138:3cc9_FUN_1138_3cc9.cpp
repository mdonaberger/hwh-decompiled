//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:3cc9_FUN_1138_3cc9.c
// Function: 1138:3cc9_FUN_1138_3cc9
// Address: 1138:3cc9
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

/* Function: FUN_1138_3cc9 at 1138:3cc9 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1138_3cc9(void)

{
  int iVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  
  iVar1 = FUN_1000_1b2b();
  return *(undefined2 *)(iVar1 + 4);
}



