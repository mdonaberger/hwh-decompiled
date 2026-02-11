//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:1bb9_FUN_1098_1bb9.c
// Function: 1098:1bb9_FUN_1098_1bb9
// Address: 1098:1bb9
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_1bb9 at 1098:1bb9 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_1bb9(void)

{
  int iVar1;
  
  FUN_1000_41cb();
  iVar1 = FUN_1128_078b();
  CREATESOLIDBRUSH();
  if (iVar1 == 0) {
    FUN_1050_1b2c();
  }
  else {
    FILLRGN();
  }
  DELETEOBJECT();
  return;
}



