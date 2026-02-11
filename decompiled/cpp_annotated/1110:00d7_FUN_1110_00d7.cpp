//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:00d7_FUN_1110_00d7.c
// Function: 1110:00d7_FUN_1110_00d7
// Address: 1110:00d7
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Memory allocation helper - Helper for memory management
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

/* Function: FUN_1110_00d7 at 1110:00d7 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_00d7(long param_1)

{
  char *pcVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_20a [256];
  undefined1 local_10a [244];
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  
  pcVar1 = (char *)0x1000;
  FUN_1000_41cb();
  if (param_1 == 0) {
    _puStack_c = (undefined1 *)0x0;
  }
  else {
    _puStack_c = (undefined1 *)param_1;
    uStack_10 = 0x10000101;
    FUN_10c0_0ede();
    _puStack_c = (undefined1 *)CONCAT22(unaff_SS,local_20a);
    uStack_10 = 0;
    uStack_12 = 1;
    uStack_14 = 0x10c0;
    pcVar1 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
    // String constant reference
    uStack_16 = 0x11a;
    FUN_1118_00d6();
    _puStack_c = (undefined1 *)CONCAT22(unaff_SS,local_10a);
  }
  uStack_10 = CONCAT22(pcVar1,0x135);
  FUN_1080_00c0();
  return;
}



