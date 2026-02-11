//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10c0:08a0_FUN_10c0_08a0.c
// Function: 10c0:08a0_FUN_10c0_08a0
// Address: 10c0:08a0
// Segment: 10c0 - Code segment - Additional application functions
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

/* Function: FUN_10c0_08a0 at 10c0:08a0 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10c0_08a0(void)

{
  int iVar1;
  undefined1 local_10e [240];
  undefined2 uStack_1e;
  char *pcStack_1c;
  undefined1 *puStack_1a;
  
  FUN_1000_41cb();
  FUN_10c0_0ede();
  FUN_1118_00d6();
  puStack_1a = local_10e;
  pcStack_1c = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  uStack_1e = 0x904;
  iVar1 = FUN_1050_129e();
  if (iVar1 != 0) {
    FUN_1050_19ba();
  }
  return 0xffff;
}



