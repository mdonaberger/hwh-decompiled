//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:0cc4_FUN_10a8_0cc4.c
// Function: 10a8:0cc4_FUN_10a8_0cc4
// Address: 10a8:0cc4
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

/* Function: FUN_10a8_0cc4 at 10a8:0cc4 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_0cc4(int param_1,int param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 uVar2;
  uint uVar3;
  undefined1 local_106 [238];
  undefined2 uStack_18;
  undefined2 uStack_16;
  uint uStack_14;
  undefined4 uStack_12;
  undefined1 *puStack_e;
  
  FUN_1000_41cb();
  uVar3 = 0;
  if (param_1 != 0xc9) {
    if (param_1 == 0xca) {
      uVar3 = 1;
    }
    else if (param_1 == 0xcb) {
      uVar3 = 0x101;
    }
  }
  if (param_2 == 0) {
    uVar3 = uVar3 | 0x10;
  }
  else if (param_2 == 1) {
    if (param_1 != 0xc9) {
      uVar3 = uVar3 | 0x20;
    }
  }
  else if (param_2 == 2) {
    uVar3 = uVar3 | 0x30;
  }
  puStack_e = local_106;
  uStack_12 = CONCAT22(param_4,param_3);
  uStack_14 = 0x1000;
  uStack_16 = 0xd38;
  puStack_e = (undefined1 *)FUN_10c0_0e35();
  uStack_12 = 0;
  uStack_16 = 0x10c0;
  uStack_18 = 0xd46;
  uStack_14 = uVar3;
  iVar1 = MESSAGEBOX();
  // Message box - Displays modal dialog with text to user
  if (iVar1 == 1) {
    uVar2 = 1;
  }
  else {
    uVar2 = 2;
  }
  return uVar2;
}



