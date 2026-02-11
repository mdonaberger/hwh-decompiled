//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4f92_FUN_1000_4f92.c
// Function: 1000:4f92_FUN_1000_4f92
// Address: 1000:4f92
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Error reporting - Handles and reports application errors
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

/* Function: FUN_1000_4f92 at 1000:4f92 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_4f92(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1000_4ef9(param_1,param_2);
  FUN_1000_4a21(param_3);
  return;
}



