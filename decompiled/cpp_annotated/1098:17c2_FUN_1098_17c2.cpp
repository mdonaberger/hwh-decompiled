//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:17c2_FUN_1098_17c2.c
// Function: 1098:17c2_FUN_1098_17c2
// Address: 1098:17c2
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

/* Function: FUN_1098_17c2 at 1098:17c2 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_17c2(undefined2 param_1,undefined2 param_2,int param_3)

{
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 **local_c;
  
  FUN_1000_41cb();
  if (*(int *)((int)*(undefined4 *)0x1498 + 2) != 0) {
    if (param_3 == 0) {
      local_c = &local_c;
      INVERTRECT(0x1000);
      // Invert rect - Inverts colors in rectangle
    }
    else {
      local_c = &local_c;
      FILLRECT(0x1000,param_3);
      // Fill rect - Fills rectangle with brush
    }
  }
  return;
}



