//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:0e08_FUN_1000_0e08.c
// Function: 1000:0e08_FUN_1000_0e08
// Address: 1000:0e08
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Dialogue display - Shows dialogue text on screen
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

/* Function: FUN_1000_0e08 at 1000:0e08 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_0e08(undefined2 param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_1112(param_1,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  return;
}



