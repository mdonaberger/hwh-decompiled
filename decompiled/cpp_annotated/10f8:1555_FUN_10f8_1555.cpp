//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f8:1555_FUN_10f8_1555.c
// Function: 10f8:1555_FUN_10f8_1555
// Address: 10f8:1555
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

/* Function: FUN_10f8_1555 at 10f8:1555 */

undefined2 * __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f8_1555(void)

{
  undefined2 *puVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  puVar1 = (undefined2 *)FUN_10a8_060b(0xc4);
  puVar1[1] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  *(undefined2 *)CONCAT22(in_DX,puVar1) = 0x96e;
  puVar1[3] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[2] = 0xa38;
  puVar1[5] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[4] = 0xad7;
  puVar1[7] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[6] = 0xb64;
  puVar1[9] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[8] = 0xb8a;
  puVar1[0xb] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[10] = 0xbba;
  puVar1[0xd] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0xc] = 0xbe8;
  puVar1[0xf] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0xe] = 0xc16;
  puVar1[0x11] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x10] = 0xc4a;
  puVar1[0x13] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x12] = 0xc7f;
  puVar1[0x15] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x14] = 0xcc7;
  puVar1[0x17] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x16] = 0xd01;
  puVar1[0x19] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x18] = 0xdbb;
  puVar1[0x1b] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x1a] = 0xdf7;
  puVar1[0x25] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x24] = 0xe32;
  puVar1[0x27] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x26] = 0xe6e;
  puVar1[0x1d] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x1c] = 0xea6;
  puVar1[0x1f] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x1e] = 0xeee;
  puVar1[0x21] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x20] = 0xf26;
  puVar1[0x23] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x22] = 0xf61;
  puVar1[0x29] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x28] = 0xf98;
  puVar1[0x2b] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x2a] = 0xfc3;
  puVar1[0x2d] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x2c] = 0xff3;
  puVar1[0x2f] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x2e] = 0x1031;
  puVar1[0x31] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x30] = 0x1063;
  puVar1[0x33] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x32] = 0x109f;
  puVar1[0x35] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x34] = 0x10d6;
  puVar1[0x37] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x36] = (char *)s_NewAnimation_1_1150_1109 + 1;
  // String constant reference
  puVar1[0x39] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x38] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x26;
  // String constant reference
  puVar1[0x3b] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x3a] = (char *)s_thing_>what_is_bad__1150_1166 + 0xc;
  // String constant reference
  puVar1[0x3d] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x3c] = (char *)s_ExpandIfNeeded_1_1150_11a2 + 6;
  // String constant reference
  puVar1[0x3f] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x3e] = (char *)s_ExpandIfNeeded_2_1150_11c7 + 0xf;
  // String constant reference
  puVar1[0x41] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x40] = (char *)s_Failure_with_no_catch_block_acti_1150_11fa + 0xd;
  // String constant reference
  puVar1[0x43] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x42] = (char *)s_rotateCursor_1150_1238 + 3;
  // String constant reference
  puVar1[0x45] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x44] = (char *)s_Assert_Failed__Line__d_in__s___s_1150_1268 + 1;
  // String constant reference
  puVar1[0x47] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x46] = (char *)s_ScanRgnRects_1_1150_1297 + 6;
  // String constant reference
  puVar1[0x49] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x48] = (char *)s_ScanRgnRects_3_1150_12cb + 6;
  // String constant reference
  puVar1[0x4b] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x4a] = 0x1316;
  puVar1[0x4d] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x4c] = (char *)s_Call_to_null_engine_api__1150_1355 + 4;
  // String constant reference
  puVar1[0x4f] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x4e] = 0x1389;
  puVar1[0x51] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x50] = (char *)s_GetPopupId_returned_invalid_id_1150_13a0 + 0x1b;
  // String constant reference
  puVar1[0x53] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x52] = (char *)s_GButtonOpForState_saving_bits_an_1150_13d6 + 0x17;
  // String constant reference
  puVar1[0x55] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x54] = (char *)s_Memory_error__1150_1416 + 9;
  // String constant reference
  puVar1[0x57] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x56] = (char *)s_BEGIN_DISPOSE_1150_144e + 3;
  // String constant reference
  puVar1[0x59] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x58] = (char *)s_END_SHOW_1150_1480 + 1;
  // String constant reference
  puVar1[0x5b] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x5a] = 0x14ab;
  puVar1[0x5d] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x5c] = (char *)s_AdjustColorTable_indicates_ctbl_a_1150_14b0 + 0x2d;
  // String constant reference
  puVar1[0x5f] = (char *)s_No_room_for_animation_record_1150_10ec + 0xc;
  // String constant reference
  puVar1[0x5e] = (char *)s_Helvetica_1150_150c + 1;
  // String constant reference
  puVar1[0x61] = 0x1090;
  puVar1[0x60] = 0x6b;
  return puVar1;
}



