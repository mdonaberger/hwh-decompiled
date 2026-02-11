//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:336e_FUN_1000_336e.c
// Function: 1000:336e_FUN_1000_336e
// Address: 1000:336e
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Animation engine - Manages sprite animations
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

/* Function: FUN_1000_336e at 1000:336e */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1000_336e(undefined2 param_1,int *param_2)

{
  *param_2 = *param_2 + -1;
  return;
}



