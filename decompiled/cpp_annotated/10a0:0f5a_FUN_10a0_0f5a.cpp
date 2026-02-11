//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a0:0f5a_FUN_10a0_0f5a.c
// Function: 10a0:0f5a_FUN_10a0_0f5a
// Address: 10a0:0f5a
// Segment: 10a0 - Code segment - Additional application functions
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

/* Function: FUN_10a0_0f5a at 10a0:0f5a */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a0_0f5a(void)

{
  char cVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_c;
  undefined2 local_a;
  char *local_8;
  
  local_8 = (char *)0xf6c;
  FUN_1000_41cb();
  local_8 = (char *)0xf71;
  FUN_1018_1648();
  local_8 = (char *)0xf76;
  FUN_1050_19cf();
  local_8 = (char *)0xf7b;
  FUN_10b0_0000();
  local_8 = (char *)0xf80;
  FUN_1088_13ff();
  local_8 = (char *)0xf85;
  FUN_1048_1cce();
  local_8 = (char *)0x1048;
  local_a = 0xf8c;
  cVar1 = FUN_10c0_148e();
  if (cVar1 != '\0') {
    local_8 = (char *)&local_c;
    local_a = 0x10c0;
    local_c = 0xfaf;
    FUN_10b0_0110();
  }
  local_8 = (char *)0xfb7;
  FUN_1078_0000();
  local_8 = (char *)0xfbc;
  FUN_1098_0000();
  local_8 = (char *)0xfc1;
  FUN_10a0_1085();
  local_8 = (char *)0xfc6;
  FUN_10a0_16cf();
  local_8 = (char *)0xfce;
  FUN_10a0_13ae();
  local_8 = (char *)0xfd3;
  FUN_10a0_10ce();
  local_8 = (char *)0xfd8;
  FUN_10f0_0000();
  local_8 = (char *)0xfdd;
  FUN_10f0_5f30();
  local_8 = (char *)0xfe2;
  FUN_10a0_05a0();
  local_8 = (char *)0x0;
  local_a = 0x80;
  local_c = *(undefined2 *)0x62d0;
  FUN_1100_0d1c(*(undefined2 *)0x62ce);
  local_8 = (char *)s_No_room_for_animation_record_1150_10ec + 0x14;
  // String constant reference
  local_a = 0x1001;
  FUN_10a0_1745();
  local_8 = (char *)0x1009;
  FUN_10c0_11ff();
  local_8 = (char *)*(undefined2 *)0x62ce;
  local_a = 0x10c0;
  local_c = 0x1016;
  FUN_1128_107b();
  local_8 = (char *)0x101e;
  FUN_1018_1b5d();
  *(undefined1 *)0x62e2 = 2;
  return;
}



