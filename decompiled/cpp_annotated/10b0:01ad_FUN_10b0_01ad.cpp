//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:01ad_FUN_10b0_01ad.c
// Function: 10b0:01ad_FUN_10b0_01ad
// Address: 10b0:01ad
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_01ad at 10b0:01ad */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_01ad(void)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 **local_16 [3];
  undefined2 local_10;
  char *local_e;
  undefined2 ****local_c;
  
  FUN_1000_41cb();
  FUN_10e0_0cc1();
  FUN_1048_1e29();
  local_c = (undefined2 ****)*(undefined2 *)0x62d2;
  local_e = (char *)0x1048;
  local_10 = 0x1e3;
  FUN_1098_0e39();
  FUN_10a0_02db();
  if (*(char *)0x194d == '\0') {
    if (*(char *)0x194c == '\x01') {
      FUN_1088_0091();
    }
  }
  else {
    FUN_1088_0091();
  }
  *(undefined2 *)0x6348 = 6;
  FUN_10e0_0cc1();
  FUN_1088_076a();
  *(undefined2 *)0x62ee = 6;
  *(undefined1 *)0x62e9 = 1;
  *(undefined2 *)0x62f0 = 0;
  FUN_10f0_26b7();
  FUN_10e0_0cc1();
  FUN_1088_0784();
  FUN_10f0_5d2d();
  FUN_10e0_0cc1();
  uVar1 = FUN_10e8_0053();
  *(undefined2 *)0x631c = in_DX;
  *(undefined2 *)0x631a = uVar1;
  FUN_10f0_68e6();
  local_c = (undefined2 ****)*(undefined2 *)0x62d2;
  local_e = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  local_10 = 0x271;
  FUN_1098_10bd();
  FUN_1048_1e29();
  FUN_10e0_0cc1();
  local_10 = FUN_10b0_0152();
  local_e = (char *)in_DX;
  FUN_10e0_0cc1();
  if (*(char *)0x194d == '\0') {
    if (*(char *)0x194c == '\x01') {
      FUN_1088_0091();
      *(undefined1 *)0x194c = 0;
    }
  }
  else {
    local_c = (undefined2 ****)local_16;
    local_e = (char *)0x10e0;
    local_10 = 0x2ac;
    FUN_1090_0000();
    local_c = &local_c;
    local_e = (char *)0x1090;
    local_10 = 0x2bd;
    FUN_1098_1a01();
    local_c = (undefined2 ****)0x2ca;
    FUN_1090_003a();
    FUN_10e0_0cc1();
    FUN_1088_0091();
  }
  FUN_10e0_0cc1();
  FUN_10a0_02f5();
  FUN_1020_10b0();
  FUN_10e0_0cc1();
  local_c = (undefined2 ****)0x311;
  FUN_1110_1607();
  return local_10;
}



