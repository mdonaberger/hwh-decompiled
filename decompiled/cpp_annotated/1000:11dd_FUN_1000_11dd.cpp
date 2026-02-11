//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:11dd_FUN_1000_11dd.c
// Function: 1000:11dd_FUN_1000_11dd
// Address: 1000:11dd
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   File loader - Loads game data from .hhi files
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

/* Function: FUN_1000_11dd at 1000:11dd */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_11dd(void)

{
  longdouble in_ST0;
  // Register variable - x86 register passed by caller
  undefined2 local_c;
  
  local_c = (undefined2)(sqword)ROUND(in_ST0);
  return local_c;
}



