//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f8:05e4_FUN_10f8_05e4.c
// Function: 10f8:05e4_FUN_10f8_05e4
// Address: 10f8:05e4
// Segment: 10f8 - Unknown segment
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

/* Function: FUN_10f8_05e4 at 10f8:05e4 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f8_05e4(undefined2 param_1,undefined2 param_2)

{
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_106 [242];
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined2 uStack_10;
  undefined1 *puStack_e;
  int iVar1;
  
  FUN_1000_41cb();
  for (iVar1 = 0; iVar1 < 0x100; iVar1 = iVar1 + 1) {
    local_106[iVar1] = (char)iVar1;
  }
  for (iVar1 = 1; iVar1 < 10; iVar1 = iVar1 + 1) {
    puStack_e = (undefined1 *)param_2;
    uStack_10 = param_1;
    uStack_12 = 0x1000;
    uStack_14 = 0x632;
    FUN_10f8_048c();
  }
  for (iVar1 = 0xf6; iVar1 < 0xff; iVar1 = iVar1 + 1) {
    puStack_e = (undefined1 *)param_2;
    uStack_10 = param_1;
    uStack_12 = 0x1000;
    uStack_14 = 0x65a;
    FUN_10f8_048c();
  }
  puStack_e = local_106;
  uStack_10 = 0x1000;
  uStack_12 = 0x677;
  FUN_10f8_0521();
  puStack_e = (undefined1 *)param_1;
  uStack_10 = 0x1000;
  uStack_12 = 0x68a;
  FUN_10f8_0553();
  return;
}



