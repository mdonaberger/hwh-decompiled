//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1808_FUN_1000_1808.c
// Function: 1000:1808_FUN_1000_1808
// Address: 1000:1808
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Memory alloc - Allocates memory from heap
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

/* Function: FUN_1000_1808 at 1000:1808 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_1808(undefined2 param_1)

{
  undefined2 uVar1;
  
  uVar1 = FUN_1000_1767(0x42,param_1,0);
  FUN_1000_17ab(uVar1);
  return;
}



