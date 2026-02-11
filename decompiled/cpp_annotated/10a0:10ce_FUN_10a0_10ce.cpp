//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a0:10ce_FUN_10a0_10ce.c
// Function: 10a0:10ce_FUN_10a0_10ce
// Address: 10a0:10ce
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

/* Function: FUN_10a0_10ce at 10a0:10ce */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a0_10ce(void)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  int in_DX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_12e [256];
  undefined4 local_2e;
  undefined4 local_2a;
  undefined2 local_26;
  undefined2 local_1a;
  char *pcStack_18;
  undefined2 uStack_16;
  char *pcStack_14;
  char *pcStack_12;
  char *pcStack_10;
  undefined2 uStack_e;
  undefined1 *puStack_c;
  
  FUN_1000_41cb();
  FUN_1138_0000();
  *(undefined1 *)0x62e8 = 0;
  _puStack_c = (undefined1 *)
               CONCAT22((char *)s_No_room_for_animation_record_1150_10ec + 0xc,puStack_c);
               // String constant reference
  puVar1 = (undefined2 *)FUN_10a0_1bd2();
  local_2a = (undefined2 *)CONCAT22(in_DX,puVar1);
  _puStack_c = (undefined1 *)CONCAT22(unaff_SS,local_12e);
  uStack_e = puVar1[1];
  pcStack_10 = (char *)*local_2a;
  pcStack_12 = (char *)0x10a0;
  pcStack_14 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0xe;
  // String constant reference
  FUN_1120_103c();
  _puStack_c = (undefined1 *)0x0;
  uStack_e = 0xc9;
  pcStack_10 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
  // String constant reference
  pcStack_12 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x1f;
  // String constant reference
  uVar2 = FUN_1128_0d24();
  *(int *)0x62d0 = in_DX;
  *(undefined2 *)0x62ce = uVar2;
  _puStack_c = (undefined1 *)
               CONCAT22((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x30,puStack_c);
               // String constant reference
  pcStack_14 = (char *)FUN_1000_415e();
  if (pcStack_14 != (char *)0x0 || in_DX != 0) {
    *(undefined2 *)((int)pcStack_14 + 3) = 0x1088;
    *(undefined2 *)((int)pcStack_14 + 1) =
         (char *)s_OpenActivityResFile__OpenResFile_1150_1954 + 0x2c;
         // String constant reference
    *(undefined2 *)((int)pcStack_14 + 3) = 0x10a0;
    *(undefined2 *)((int)pcStack_14 + 1) = (char *)s_bad_region_1150_12c0 + 1;
    // String constant reference
    *(undefined2 *)((int)pcStack_14 + 3) = 0x10a0;
    *(undefined2 *)((int)pcStack_14 + 1) = (char *)s_Call_to_null_engine_api__1150_133c + 0x15;
    // String constant reference
    local_1a = 6;
  }
  local_2e = CONCAT22(in_DX,pcStack_14);
  _puStack_c = (undefined1 *)CONCAT22(unaff_SS,local_12e);
  uStack_e = *(undefined2 *)0x62d0;
  pcStack_10 = (char *)*(undefined2 *)0x62ce;
  uStack_16 = 0x1000;
  pcStack_18 = (char *)s_Sizes_are_different_1150_11b3 + 4;
  // String constant reference
  FUN_1088_00b9();
  *(undefined4 *)0x62d6 = local_2e;
  *(undefined4 *)0x62d2 = *(undefined4 *)((int)local_2e + 0x14);
  _puStack_c = (undefined1 *)0x108811db;
  FUN_1098_0f74();
  _puStack_c = (undefined1 *)0x109811ee;
  FUN_1128_0f01();
  _puStack_c = (undefined1 *)CONCAT22(0x11f7,puStack_c);
  SETACTIVEWINDOW();
  // Set active window - Activates specified window
  *(undefined2 *)0x14 = local_26;
  return;
}



