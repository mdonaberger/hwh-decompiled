//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1090:1853_FUN_1090_1853.c
// Function: 1090:1853_FUN_1090_1853
// Address: 1090:1853
// Segment: 1090 - Code segment - Additional application functions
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

/* Function: FUN_1090_1853 at 1090:1853 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1090_1853(void)

{
  undefined2 local_4a [16];
  undefined2 uStack_2a;
  undefined2 uStack_28;
  undefined2 *puStack_26;
  
  FUN_1000_41cb();
  FUN_1090_0000();
  local_4a[0] = 2;
  puStack_26 = local_4a;
  uStack_28 = 0x1000;
  uStack_2a = 0x18ac;
  FUN_1090_104e();
  FUN_1090_003a();
  return;
}



