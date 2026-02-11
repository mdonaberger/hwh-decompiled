//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:1126_FUN_10f0_1126.c
// Function: 10f0:1126_FUN_10f0_1126
// Address: 10f0:1126
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_1126 at 10f0:1126 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_1126(void)

{
  long *plVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  char in_stack_00000014;
  undefined4 local_e;
  
  FUN_1000_41cb();
  FUN_1090_0000();
  plVar1 = (long *)FUN_10f0_2282();
  local_e = (long *)CONCAT22(in_DX,plVar1);
  if ((local_e != (long *)0x0) && (*local_e != 0)) {
    FUN_1098_1bb9();
    if (in_stack_00000014 != '\0') {
      FUN_1098_1c62();
    }
    FUN_1128_0060();
  }
  FUN_1090_003a();
  return;
}



