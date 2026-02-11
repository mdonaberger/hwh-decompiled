//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:45b4_FUN_1000_45b4.c
// Function: 1000:45b4_FUN_1000_45b4
// Address: 1000:45b4
// Segment: 1000 - Main code segment - Core application logic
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

/* Function: FUN_1000_45b4 at 1000:45b4 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_45b4(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1000_4712(param_1,param_2,param_3,0,DAT_1150_0045);
  // Data reference: segment 1150 (Data segment - Global data and strings)
  return;
}



