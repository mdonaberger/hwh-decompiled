//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:2db4_FUN_1000_2db4.c
// Function: 1000:2db4_FUN_1000_2db4
// Address: 1000:2db4
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Linked list operation - Manipulates linked list (wrapper)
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

/* Function: FUN_1000_2db4 at 1000:2db4 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_2db4(char param_1,int *param_2)

{
  *param_2 = *param_2 + -1;
  FUN_1000_2dd8((int)param_1,(int *)param_2,param_2._2_2_);
  return;
}



