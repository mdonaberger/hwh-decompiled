//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:0e38_FUN_10a8_0e38.c
// Function: 10a8:0e38_FUN_10a8_0e38
// Address: 10a8:0e38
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

/* Function: FUN_10a8_0e38 at 10a8:0e38 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_0e38(undefined2 param_1,undefined2 param_2)

{
  undefined1 local_104 [244];
  undefined2 uStack_10;
  undefined2 uStack_e;
  undefined2 uStack_c;
  undefined2 uStack_a;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0xe4a;
  FUN_1000_41cb();
  puStack_8 = local_104;
  uStack_a = param_2;
  uStack_c = param_1;
  uStack_e = 0x1000;
  uStack_10 = 0xe5b;
  puStack_8 = (undefined1 *)FUN_10c0_0ede();
  uStack_a = 0x10c0;
  uStack_c = 0xe64;
  FUN_10a8_0df0();
  return;
}



