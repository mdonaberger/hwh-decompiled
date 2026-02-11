//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:00ac_FUN_10b0_00ac.c
// Function: 10b0:00ac_FUN_10b0_00ac
// Address: 10b0:00ac
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_00ac at 10b0:00ac */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_00ac(void)

{
  int iVar1;
  
  FUN_1000_41cb();
  iVar1 = FUN_1018_0e30();
  if (iVar1 != -1) {
    FUN_10b0_0078(&stack0xfffa);
  }
  return;
}



