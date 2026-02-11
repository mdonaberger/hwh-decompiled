//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:0faf_FUN_10a8_0faf.c
// Function: 10a8:0faf_FUN_10a8_0faf
// Address: 10a8:0faf
// Segment: 10a8 - Unknown segment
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

/* Function: FUN_10a8_0faf at 10a8:0faf */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_0faf(long param_1)

{
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_104 [244];
  undefined2 uStack_10;
  undefined2 uStack_e;
  undefined *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0xfc1;
  FUN_1000_41cb();
  if (param_1 == 0) {
    return 1;
  }
  puStack_8 = local_104;
  puStack_c = (undefined *)param_1;
  uStack_e = 0x1000;
  uStack_10 = 0xfe1;
  FUN_10a8_0f6c();
  puStack_8 = local_104;
  puStack_c = &UNK_1000_0fee;
  FUN_10a8_0df0();
  *(undefined1 *)0x71ba = 1;
  return 0;
}



