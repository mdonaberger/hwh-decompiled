//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:1060_FUN_1098_1060.c
// Function: 1098:1060_FUN_1098_1060
// Address: 1098:1060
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

/* Function: FUN_1098_1060 at 1098:1060 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_1060(undefined4 param_1)

{
  undefined2 local_c;
  undefined2 *local_a;
  
  FUN_1000_41cb();
  if (*(int *)((int)param_1 + 0x14) != 0) {
    local_a = &local_c;
    local_c = 0;
    INVALIDATERECT(0x1000);
    // Invalidate rect - Marks area for repainting
  }
  return;
}



