//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:0d9f_FUN_1098_0d9f.c
// Function: 1098:0d9f_FUN_1098_0d9f
// Address: 1098:0d9f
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

/* Function: FUN_1098_0d9f at 1098:0d9f */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_0d9f(void)

{
  undefined1 local_34 [28];
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined1 *puStack_14;
  
  FUN_1000_41cb();
  FUN_1000_480f();
  puStack_14 = (undefined1 *)0x1000;
  uStack_16 = 0xddc;
  FUN_1098_0846();
  puStack_14 = local_34;
  uStack_16 = 0x1000;
  uStack_18 = 0xdf9;
  FUN_1098_1eca();
  FUN_1098_090d();
  return 0;
}



