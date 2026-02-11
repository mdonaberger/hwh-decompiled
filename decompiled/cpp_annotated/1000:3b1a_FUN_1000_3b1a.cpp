//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:3b1a_FUN_1000_3b1a.c
// Function: 1000:3b1a_FUN_1000_3b1a
// Address: 1000:3b1a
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

/* Function: FUN_1000_3b1a at 1000:3b1a */

void FUN_1000_3b1a(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1000_3a9a(0x61,0,10,param_1,param_2,param_3,0);
  return;
}



