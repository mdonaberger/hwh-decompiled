//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1100:0d1c_FUN_1100_0d1c.c
// Function: 1100:0d1c_FUN_1100_0d1c
// Address: 1100:0d1c
// Segment: 1100 - Unknown segment
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1100_0d1c at 1100:0d1c */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1100_0d1c(undefined2 param_1,undefined2 param_2,int param_3)

{
  char cVar1;
  
  FUN_1000_41cb();
  if ((param_3 != -1) && (cVar1 = FUN_1100_0c50(), cVar1 != '\0')) {
    return;
  }
  FUN_1098_04fb();
  FUN_1100_0c27();
  FUN_1100_0b54();
  FUN_1128_1390();
  return;
}



