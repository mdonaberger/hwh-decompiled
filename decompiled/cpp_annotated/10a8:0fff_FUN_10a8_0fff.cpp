//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:0fff_FUN_10a8_0fff.c
// Function: 10a8:0fff_FUN_10a8_0fff
// Address: 10a8:0fff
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

/* Function: FUN_10a8_0fff at 10a8:0fff */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_0fff(int param_1)

{
  char cVar1;
  byte extraout_AH;
  byte extraout_AH_00;
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_204 [256];
  undefined1 local_104 [242];
  undefined2 uStack_12;
  char *pcStack_10;
  undefined1 *puStack_e;
  
  uVar2 = 0x1000;
  FUN_1000_41cb();
  if (param_1 == 0) {
    return (int)CONCAT31((uint3)extraout_AH,1);
  }
  _puStack_e = (undefined1 *)0xc81000;
  pcStack_10 = (char *)0x1033;
  FUN_10a8_0f13();
  _puStack_e = (undefined1 *)CONCAT22(param_1,0x1000);
  pcStack_10 = (char *)0x1041;
  cVar1 = FUN_10a8_0f3e();
  if (cVar1 == '\0') {
    _puStack_e = (undefined1 *)0x1000;
    pcStack_10 = (char *)0x1054;
    cVar1 = FUN_10a8_0f3e();
    if (cVar1 == '\0') {
      _puStack_e = (undefined1 *)CONCAT22(unaff_SS,local_204);
      pcStack_10 = (char *)0x1000;
      uVar2 = 0x10c0;
      uStack_12 = 0x106a;
      FUN_10c0_0d2e();
    }
    _puStack_e = (undefined1 *)(long)param_1;
    uStack_12 = 0x107e;
    pcStack_10 = (char *)uVar2;
    FUN_1120_1498();
    _puStack_e = (undefined1 *)CONCAT22(unaff_SS,local_204);
    pcStack_10 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
    // String constant reference
    uVar2 = 0x10c0;
    uStack_12 = 0x1092;
    FUN_10c0_0cbc();
  }
  _puStack_e = (undefined1 *)CONCAT22(unaff_SS,local_104);
  uStack_12 = 0x10a6;
  pcStack_10 = (char *)uVar2;
  FUN_10c0_0cbc();
  _puStack_e = (undefined1 *)0x10c010b3;
  FUN_10a8_0df0();
  *(undefined1 *)0x71ba = 1;
  return (uint)extraout_AH_00 << 8;
}



