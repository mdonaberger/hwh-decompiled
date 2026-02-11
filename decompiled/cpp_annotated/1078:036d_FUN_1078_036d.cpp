//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1078:036d_FUN_1078_036d.c
// Function: 1078:036d_FUN_1078_036d
// Address: 1078:036d
// Segment: 1078 - Unknown segment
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

/* Function: FUN_1078_036d at 1078:036d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1078_036d(undefined2 *param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1078_0320(*(undefined2 *)0x6160,*(undefined2 *)0x6162);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  puVar1[1] = 0x1020;
  *param_1 = (char *)s_GButtonOpForState_saving_bits_an_1150_13d6 + 0x1d;
  // String constant reference
  puVar1[3] = 0x1020;
  puVar1[2] = 0x62a;
  puVar1[5] = 0x1020;
  puVar1[4] = (char *)s_callback_deleted__op____d__chan___1150_20b1 + 9;
  // String constant reference
  puVar1[7] = 0x1020;
  puVar1[6] = (char *)s_script___s__has_no_play_function_1150_1b21 + 0x14;
  // String constant reference
  puVar1[9] = 0x1020;
  puVar1[8] = (char *)s_already_have_deferred_unload_in_e_1150_1b51 + 0x21;
  // String constant reference
  puVar1[0xb] = 0x1020;
  puVar1[10] = (char *)s_gNumCompositeFrame_about_to_exce_1150_1bc8 + 0xb;
  // String constant reference
  puVar1[0xd] = 0x1020;
  puVar1[0xc] = (char *)s_Error_in_MOVIStart__Couldn_t_all_1150_1c29 + 0xb;
  // String constant reference
  puVar1[0xf] = 0x1020;
  puVar1[0xe] = (char *)s_Error_in_MOVIStart__Couldn_t_get_1150_1c58 + 0x27;
  // String constant reference
  puVar1[0x11] = 0x1020;
  puVar1[0x10] = (char *)s_configuration_1150_1dbb + 6;
  // String constant reference
  puVar1[0x13] = 0x1020;
  puVar1[0x12] = (char *)s_no_theMOVIHdr_ptr_1150_1cc4 + 6;
  // String constant reference
  puVar1[0x15] = 0x1020;
  puVar1[0x14] = (char *)s_got_BMAP_band_before_HEADer_1150_1d1a + 0x19;
  // String constant reference
  puVar1[0x17] = 0x1020;
  puVar1[0x16] = (char *)s_Unable_to_create_or_open_pref_fi_1150_1d72 + 0x1b;
  // String constant reference
  puVar1[0x19] = 0x1020;
  puVar1[0x18] = (char *)s_MOVI_rev_mismatch_1150_1cec + 0xc;
  // String constant reference
  puVar1[0x1b] = 0x1020;
  puVar1[0x1a] = 0x7bc;
  puVar1[0x1d] = 0x1020;
  puVar1[0x1c] = 0x7f0;
  puVar1[0x1f] = 0x1020;
  puVar1[0x1e] = 0x83c;
  puVar1[0x21] = 0x1020;
  puVar1[0x20] = 0x8ae;
  puVar1[0x23] = 0x1020;
  puVar1[0x22] = 0x8e4;
  puVar1[0x25] = 0x1020;
  puVar1[0x24] = 0x94c;
  puVar1[0x27] = 0x1020;
  puVar1[0x26] = 0x98d;
  puVar1[0x29] = 0x1020;
  puVar1[0x28] = 0x9d3;
  puVar1[0x2b] = 0x1020;
  puVar1[0x2a] = 0xa32;
  puVar1[0x2d] = 0x1020;
  puVar1[0x2c] = 0xa51;
  puVar1[0x2f] = 0x1020;
  puVar1[0x2e] = 0xa75;
  puVar1[0x31] = 0x1020;
  puVar1[0x30] = 0xa11;
  puVar1[0x33] = 0x1020;
  puVar1[0x32] = 0x9f2;
  puVar1[0x35] = 0x1020;
  puVar1[0x34] = 0xa99;
  puVar1[0x37] = 0x1020;
  puVar1[0x36] = 0xb01;
  puVar1[0x39] = 0x1020;
  puVar1[0x38] = 0xb71;
  puVar1[0x3b] = 0x1020;
  puVar1[0x3a] = 0xbf6;
  puVar1[0x3d] = 0x1020;
  puVar1[0x3c] = (char *)s_Sorry__a_file_needed_for_the_ope_1150_1dcc + 0x20;
  // String constant reference
  puVar1[0x3f] = 0x1020;
  puVar1[0x3e] = (char *)s_Sorry__a_file_needed_for_the_ope_1150_1dcc + 0x89;
  // String constant reference
  puVar1[0x41] = 0x1020;
  puVar1[0x40] = (char *)s_AllocateCacheData_sufficient_cac_1150_1eb6 + 5;
  // String constant reference
  puVar1[0x43] = 0x1020;
  puVar1[0x42] = (char *)s_Sorry__a_file_needed_for_the_ope_1150_1dcc + 0x67;
  // String constant reference
  puVar1[0x45] = 0x1020;
  puVar1[0x44] = (char *)s_Sorry__a_file_needed_for_the_ope_1150_1dcc + 199;
  // String constant reference
  puVar1[0x47] = 0x1020;
  puVar1[0x46] = (char *)s_Sorry__a_file_needed_for_the_ope_1150_1dcc + 0x45;
  // String constant reference
  puVar1[0x49] = 0x1020;
  puVar1[0x48] = 0x13b;
  puVar1[0x4b] = 0x1020;
  puVar1[0x4a] = 0x26b;
  puVar1[0x4d] = 0x1020;
  puVar1[0x4c] = 0x583;
  puVar1[0x4f] = 0x1020;
  puVar1[0x4e] = 0x5c4;
  puVar1[0x51] = 0x1020;
  puVar1[0x50] = (char *)s_AllocateCacheData_sufficient_cac_1150_1eb6 + 0x27;
  // String constant reference
  puVar1[0x53] = 0x1020;
  puVar1[0x52] = (char *)s_AllocateCacheData_sufficient_cac_1150_1eb6 + 0x3f;
  // String constant reference
  puVar1[0x55] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x54] = 0x6182;
  puVar1[0x57] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x56] = 0x619e;
  puVar1[0x59] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x58] = 0x5f6a;
  puVar1[0x5b] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x5a] = 0x6056;
  puVar1[0x5d] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x5c] = 0x6439;
  puVar1[0x5f] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x5e] = 0x6384;
  puVar1[0x61] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x60] = 0x6306;
  puVar1[99] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x62] = 0x634c;
  puVar1[0x65] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[100] = 0x6367;
  puVar1[0x67] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x66] = 0x6ae9;
  puVar1[0x69] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x68] = 0x6a9e;
  puVar1[0x6b] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x6a] = 0x6ac2;
  puVar1[0x6d] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x6c] = (char *)s_LoadSprites_1_1150_2ed2 + 0xb;
  // String constant reference
  puVar1[0x6f] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x6e] = (char *)s_CommDlgExtendedError____ld___s__1150_3ac1 + 0x18;
  // String constant reference
  puVar1[0x71] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x70] = (char *)s_requires_16_bit_sound__Your_syst_1150_36e5 + 0x25;
  // String constant reference
  puVar1[0x73] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x72] = 0xcd1;
  puVar1[0x75] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x74] = 0xd0e;
  puVar1[0x77] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x76] = (char *)s_Couldn_t_find_preloaded_spot_1150_2a04 + 0xb;
  // String constant reference
  puVar1[0x79] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x78] = (char *)s_attempt_to_use_script___s__havin_1150_1a31 + 0xe;
  // String constant reference
  puVar1[0x7b] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x7a] = (char *)s_gNumCompositeFrame_about_to_exce_1150_1bc8 + 0x28;
  // String constant reference
  puVar1[0x7d] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x7c] = (char *)s_NewGlobal_1150_1919 + 7;
  // String constant reference
  puVar1[0x7f] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x7e] = (char *)s_OpenActivityResFile__OpenResFile_1150_1954 + 0x1f;
  // String constant reference
  puVar1[0x81] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x80] = (char *)s_Play_function_returned_kStatusEr_1150_1986 + 0x40;
  // String constant reference
  puVar1[0x83] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x82] = (char *)s_Error_in_MOVIStart__First_band_i_1150_1bfb + 0x14;
  // String constant reference
  puVar1[0x85] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x84] = 0x5e81;
  puVar1[0x87] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x86] = 0x5eaf;
  puVar1[0x89] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x88] = 0x59dd;
  puVar1[0x8b] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x8a] = 0x5a70;
  puVar1[0x8d] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x8c] = 0x5a2c;
  puVar1[0x8f] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x8e] = 0x5d71;
  puVar1[0x91] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x90] = 0x4441;
  puVar1[0x93] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x92] = 0x447d;
  puVar1[0x95] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x94] = 0x46ef;
  puVar1[0x97] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x96] = 0x4738;
  puVar1[0x99] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x98] = 0x478d;
  puVar1[0x9b] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x9a] = (char *)s_GetProcAddress_failed_1150_1a09 + 0x10;
  // String constant reference
  puVar1[0x9d] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x9c] = 0x5437;
  puVar1[0x9f] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x9e] = 0x5507;
  puVar1[0xa1] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xa0] = 0x5544;
  puVar1[0xa3] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xa2] = 0x5581;
  puVar1[0xa5] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xa4] = (char *)s_Long_sprite_size_h_truncated_1150_3154 + 5;
  // String constant reference
  puVar1[0xa7] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xa6] = 0x53d4;
  puVar1[0xa9] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xa8] = 0x55c3;
  puVar1[0xab] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xaa] = 0x563f;
  puVar1[0xad] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xac] = 0x56b5;
  puVar1[0xaf] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xae] = 0x57b0;
  puVar1[0xb1] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xb0] = 0x58b5;
  puVar1[0xb3] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xb2] = 0x5858;
  puVar1[0xb5] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xb4] = 0x572e;
  puVar1[0xb7] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xb6] = 0x5804;
  puVar1[0xb9] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xb8] = 0x58db;
  puVar1[0xbb] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xba] = 0x5935;
  puVar1[0xbd] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xbc] = 0x5078;
  puVar1[0xbf] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xbe] = 0x50dd;
  puVar1[0xc1] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xc0] = 0x5158;
  puVar1[0xc3] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xc2] = 0x51cb;
  puVar1[0xc5] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xc4] = 0x5249;
  puVar1[199] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xc6] = 0x52ad;
  puVar1[0xc9] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[200] = 0x5348;
  puVar1[0xcb] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xca] = (char *)s_Use_Sound_Spooling_1150_32d6 + 0x10;
  // String constant reference
  puVar1[0xcd] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xcc] = (char *)s_Dialog_timer_not_set_1150_33fe + 6;
  // String constant reference
  puVar1[0xcf] = 0x1020;
  puVar1[0xce] = (char *)s_qwADD__fid____d__snd____d__callb_1150_28c1 + 10;
  // String constant reference
  puVar1[0xd1] = 0x1020;
  puVar1[0xd0] = (char *)s_qwaveAddMacSND__lx__lx__1150_28a9 + 4;
  // String constant reference
  puVar1[0xd3] = 0x1020;
  puVar1[0xd2] = (char *)s_qwADD__fid____d__snd____d__callb_1150_28c1 + 0x5c;
  // String constant reference
  puVar1[0xd5] = 0x1020;
  puVar1[0xd4] = (char *)s_progicon_1150_3c29 + 7;
  // String constant reference
  puVar1[0xd7] = 0x1078;
  puVar1[0xd6] = (char *)s_Error_in_MOVIStart__Couldn_t_get_1150_1c58 + 0xb;
  // String constant reference
  puVar1[0xd9] = 0x10e8;
  puVar1[0xd8] = 0x7d3;
  puVar1[0xdb] = 0x1078;
  puVar1[0xda] = (char *)s_gNumCompositeFrame_about_to_exce_1150_1bc8 + 0x19;
  // String constant reference
  puVar1[0xdd] = 0x1078;
  puVar1[0xdc] = (char *)s_Error_in_MOVIStart__Couldn_t_get_1150_1c58 + 0x23;
  // String constant reference
  puVar1[0xdf] = 0x1018;
  puVar1[0xde] = (char *)s_GetPrefId_1150_1d95 + 4;
  // String constant reference
  puVar1[0xe1] = 0x1018;
  puVar1[0xe0] = (char *)s_Sorry__a_file_needed_for_the_ope_1150_1dcc + 0x61;
  // String constant reference
  puVar1[0xe3] = 0x10e8;
  puVar1[0xe2] = 0x886;
  puVar1[0xe5] = 0x1018;
  puVar1[0xe4] = (char *)s_got_BMAP_band_before_HEADer_1150_1d1a + 0x10;
  // String constant reference
  puVar1[0xe7] = 0x1018;
  puVar1[0xe6] = (char *)s_MOVI_version_mismatch_1150_1cd6 + 0x15;
  // String constant reference
  puVar1[0xe9] = 0x1018;
  puVar1[0xe8] = (char *)s_Arial_1150_1d56 + 4;
  // String constant reference
  puVar1[0xeb] = 0x1018;
  puVar1[0xea] = (char *)s_Error_in_MOVIStart__Couldn_t_get_1150_1c58 + 0x2c;
  // String constant reference
  puVar1[0xed] = 0x1018;
  puVar1[0xec] = (char *)s_got_another_HEADer_1150_1cb1 + 5;
  // String constant reference
  puVar1[0xef] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xee] = (char *)s_Invalid_access_code_1150_4900 + 6;
  // String constant reference
  puVar1[0xf1] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0xf0] = 0x47e9;
  puVar1[0xf3] = 0x10e8;
  puVar1[0xf2] = 0x942;
  puVar1[0xf5] = 0x10e8;
  puVar1[0xf4] = 0x904;
  puVar1[0xf7] = 0x10e8;
  puVar1[0xf6] = 0x8a7;
  puVar1[0xf9] = 0x1080;
  puVar1[0xf8] = (char *)s_ExpandIfNeeded_2_1150_11c7 + 5;
  // String constant reference
  puVar1[0xfb] = 0x1080;
  puVar1[0xfa] = (char *)s_Failure_with_no_catch_block_acti_1150_11fa + 0x16;
  // String constant reference
  puVar1[0xfd] = 0x1080;
  puVar1[0xfc] = (char *)s_ScanRgnRects_4_1150_12e5 + 2;
  // String constant reference
  puVar1[0xff] = 0x1080;
  puVar1[0xfe] = (char *)s_GButtonOpForState_saving_bits_an_1150_13d6 + 0x18;
  // String constant reference
  puVar1[0x101] = 0x1080;
  puVar1[0x100] = 0x1525;
  puVar1[0x103] = 0x1080;
  puVar1[0x102] = 0x161c;
  puVar1[0x105] = 0x1080;
  puVar1[0x104] = 0x1674;
  puVar1[0x107] = 0x1080;
  puVar1[0x106] = 0x1762;
  puVar1[0x109] = 0x1080;
  puVar1[0x108] = 0x17bb;
  puVar1[0x10b] = 0x1080;
  puVar1[0x10a] = 0x18cf;
  puVar1[0x10d] = 0x1080;
  puVar1[0x10c] = 0x1928;
  puVar1[0x10f] = 0x1080;
  puVar1[0x10e] = (char *)s_Play_function_returned_kStatusEr_1150_1986;
  // String constant reference
  puVar1[0x111] = 0x1080;
  puVar1[0x110] = (char *)s_LoadScript__LoadLibraryUsingPath_1150_19d4 + 0xc;
  // String constant reference
  puVar1[0x113] = 0x1080;
  puVar1[0x112] = (char *)s_attempt_to_use_script___s__havin_1150_1a31 + 0x20;
  // String constant reference
  puVar1[0x115] = 0x1080;
  puVar1[0x114] = (char *)s_attempt_to_use_script___s__havin_1150_1a7d + 0x2a;
  // String constant reference
  puVar1[0x117] = 0x1080;
  puVar1[0x116] = (char *)s_attempt_to_use_script___s__havin_1150_1acf + 0x33;
  // String constant reference
  puVar1[0x119] = 0x1080;
  puVar1[0x118] = 0xde4;
  puVar1[0x11b] = 0x1080;
  puVar1[0x11a] = 0xeaf;
  puVar1[0x11d] = 0x10c0;
  puVar1[0x11c] = 0x657;
  puVar1[0x11f] = 0x10c0;
  puVar1[0x11e] = 0x68d;
  puVar1[0x121] = 0x10c0;
  puVar1[0x120] = 0x724;
  puVar1[0x123] = 0x10c0;
  puVar1[0x122] = 0x74e;
  puVar1[0x125] = 0x10c0;
  puVar1[0x124] = 0x779;
  puVar1[0x127] = 0x10c0;
  puVar1[0x126] = 0x7e9;
  puVar1[0x129] = 0x10c0;
  puVar1[0x128] = 0x82f;
  puVar1[299] = 0x10c0;
  puVar1[0x12a] = 0x85c;
  puVar1[0x12d] = 0x10a0;
  puVar1[300] = 0x60d;
  puVar1[0x12f] = 0x10a0;
  puVar1[0x12e] = 0x62c;
  puVar1[0x131] = 0x1088;
  puVar1[0x130] = 0x6c4;
  puVar1[0x133] = 0x1088;
  puVar1[0x132] = 0x6f6;
  puVar1[0x135] = 0x10a8;
  puVar1[0x134] = 0xafe;
  puVar1[0x137] = 0x10a8;
  puVar1[0x136] = 0xbb3;
  puVar1[0x139] = 0x10a8;
  puVar1[0x138] = 0xbdb;
  puVar1[0x13b] = 0x10a8;
  puVar1[0x13a] = 0xc03;
  puVar1[0x13d] = 0x10a8;
  puVar1[0x13c] = 0xc2b;
  puVar1[0x13f] = 0x10a8;
  puVar1[0x13e] = 0xc76;
  puVar1[0x141] = 0x1078;
  puVar1[0x140] = 0x198;
  puVar1[0x143] = 0x1078;
  puVar1[0x142] = (char *)s_attempt_to_use_script___s__havin_1150_1a7d + 0x44;
  // String constant reference
  puVar1[0x145] = 0x1088;
  puVar1[0x144] = 0x726;
  puVar1[0x147] = 0x1088;
  puVar1[0x146] = 0x76a;
  puVar1[0x149] = 0x1078;
  puVar1[0x148] = (char *)s_attempt_to_use_script___s__havin_1150_1acf + 0x51;
  // String constant reference
  puVar1[0x14b] = 0x1078;
  puVar1[0x14a] = (char *)s_CheckScriptApi_1150_1b42 + 8;
  // String constant reference
  puVar1[0x14d] = 0x1078;
  puVar1[0x14c] = (char *)s_already_have_deferred_unload_in_e_1150_1b51 + 0x17;
  // String constant reference
  puVar1[0x14f] = 0x1078;
  puVar1[0x14e] = (char *)s_DeferredScriptUnload_1150_1b78 + 0xb;
  // String constant reference
  puVar1[0x151] = 0x10a0;
  puVar1[0x150] = 0x2f5;
  puVar1[0x153] = 0x10a0;
  puVar1[0x152] = 0x2db;
  puVar1[0x155] = 0x10a0;
  puVar1[0x154] = 0x330;
  puVar1[0x157] = 0x1020;
  puVar1[0x156] = 0xeb7;
  puVar1[0x159] = 0x1038;
  puVar1[0x158] = 0xa9;
  puVar1[0x15b] = 0x10e0;
  puVar1[0x15a] = 0x416;
  puVar1[0x15d] = 0x10e0;
  puVar1[0x15c] = 0x599;
  puVar1[0x15f] = 0x10e0;
  puVar1[0x15e] = (char *)s_size_if_expanded_1150_2bd9 + 6;
  // String constant reference
  puVar1[0x161] = 0x10e0;
  puVar1[0x160] = (char *)s_waveOutPrepareHeader__line____d_c_1150_26fa + 0x10;
  // String constant reference
  puVar1[0x163] = 0x10e0;
  puVar1[0x162] = 0xe17;
  puVar1[0x165] = 0x1078;
  puVar1[0x164] = (char *)s_Error_in_MOVIStart__First_band_i_1150_1bfb + 1;
  // String constant reference
  puVar1[0x167] = 0x10e0;
  puVar1[0x166] = 0x92;
  puVar1[0x169] = 0x10e0;
  puVar1[0x168] = (char *)s_qwPREP__cb____d__buf____d__chan___1150_2610 + 0x1c;
  // String constant reference
  puVar1[0x16b] = 0x10e0;
  puVar1[0x16a] = (char *)s_ShallowDisposeSpotList_1_1150_2adf + 6;
  // String constant reference
  puVar1[0x18d] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x18;
  // String constant reference
  puVar1[0x18c] = 0x987;
  puVar1[399] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x18;
  // String constant reference
  puVar1[0x18e] = 0x99f;
  puVar1[0x191] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x18;
  // String constant reference
  puVar1[400] = 0x9b6;
  puVar1[0x193] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x18;
  // String constant reference
  puVar1[0x192] = 0x9cd;
  puVar1[0x195] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x18;
  // String constant reference
  puVar1[0x194] = 0xa12;
  puVar1[0x197] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x18;
  // String constant reference
  puVar1[0x196] = 0xa4a;
  puVar1[0x199] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x18;
  // String constant reference
  puVar1[0x198] = 0xa62;
  puVar1[0x19b] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x18;
  // String constant reference
  puVar1[0x19a] = 0xa9c;
  puVar1[0x19d] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x18;
  // String constant reference
  puVar1[0x19c] = 0xad6;
  puVar1[0x19f] = 0x1008;
  puVar1[0x19e] = 0x15f4;
  puVar1[0x1a1] = 0x1008;
  puVar1[0x1a0] = (char *)s_UseResFile_emulation_passed_refN_1150_1586;
  // String constant reference
  puVar1[0x1a3] = 0x1008;
  puVar1[0x1a2] = 0x1647;
  puVar1[0x1a7] = 0x1008;
  puVar1[0x1a6] = 0x16ba;
  puVar1[0x1a9] = 0x1008;
  puVar1[0x1a8] = 0x15b1;
  puVar1[0x1a5] = 0x1008;
  puVar1[0x1a4] = (char *)s_Courier_New_1150_1534 + 10;
  // String constant reference
  puVar1[0x1ab] = 0x10b8;
  puVar1[0x1aa] = 0x13d4;
  puVar1[0x1ad] = 0x10b8;
  puVar1[0x1ac] = (char *)s_LoadGameButtonImage_1_1150_1424 + 4;
  // String constant reference
  puVar1[0x1af] = 0x10b0;
  puVar1[0x1ae] = 0xc15;
  puVar1[0x1b1] = 0x1088;
  puVar1[0x1b0] = 0xfbb;
  puVar1[0x1b3] = 0x1088;
  puVar1[0x1b2] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x1b;
  // String constant reference
  puVar1[0x1b5] = 0x1088;
  puVar1[0x1b4] = (char *)s_dragCursor_1150_1245 + 3;
  // String constant reference
  puVar1[0x1b7] = 0x1088;
  puVar1[0x1b6] = (char *)s_Assert_Failed__Line__d_in__s___s_1150_1268 + 0xc;
  // String constant reference
  puVar1[0x1b9] = 0x1078;
  puVar1[0x1b8] = (char *)s_Error_in_MOVIStart__First_band_i_1150_1bfb + 0x19;
  // String constant reference
  puVar1[0x1bb] = 0x1008;
  puVar1[0x1ba] = 0x1771;
  puVar1[0x1bd] = 0x1018;
  puVar1[0x1bc] = 0x717;
  puVar1[0x1bf] = 0x1008;
  puVar1[0x1be] = 0x1732;
  puVar1[0x1c1] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x1c0] = 0x16b7;
  puVar1[0x1c3] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x1c2] = 0x16e1;
  puVar1[0x1c5] = 0x1018;
  puVar1[0x1c4] = 0xbf0;
  puVar1[0x1c7] = 0x1078;
  puVar1[0x1c6] = (char *)s_Error_in_MOVIStart__Couldn_t_all_1150_1c29 + 3;
  // String constant reference
  puVar1[0x1c9] = 0x1028;
  puVar1[0x1c8] = 0;
  puVar1[0x1cb] = 0x1058;
  puVar1[0x1ca] = 0xed7;
  puVar1[0x1cd] = 0x1058;
  puVar1[0x1cc] = 0xad2;
  puVar1[0x1cf] = 0x1058;
  puVar1[0x1ce] = 0xc7c;
  puVar1[0x1d1] = 0x1058;
  puVar1[0x1d0] = 0x86e;
  puVar1[0x1d3] = 0x1058;
  puVar1[0x1d2] = 0x68c;
  puVar1[0x1d5] = 0x1058;
  puVar1[0x1d4] = 0x41d;
  puVar1[0x1d7] = 0x1058;
  puVar1[0x1d6] = 0x3c8;
  puVar1[0x1d9] = 0x1018;
  puVar1[0x1d8] = (char *)s_GetScriptMainProc_1150_1a1f + 7;
  // String constant reference
  puVar1[0x1db] = 0x1018;
  puVar1[0x1da] = (char *)s_attempt_to_use_script___s__havin_1150_1a7d + 0x21;
  // String constant reference
  puVar1[0x1dd] = 0x1018;
  puVar1[0x1dc] = (char *)s_Play_function_returned_kStatusEr_1150_1986 + 1;
  // String constant reference
  puVar1[0x1df] = 0x10a8;
  puVar1[0x1de] = 0x2f2;
  puVar1[0x1e1] = 0x10a8;
  puVar1[0x1e0] = 0x37b;
  puVar1[0x1e3] = 0x1078;
  puVar1[0x1e2] = (char *)s_Engine_has_no_active_script__Qui_1150_1b9b + 3;
  // String constant reference
  puVar1[0x1e5] = 0x1078;
  puVar1[0x1e4] = (char *)s_Engine_has_no_active_script__Qui_1150_1b9b + 0x1d;
  // String constant reference
  puVar1[0x1e7] = 0x10b0;
  puVar1[0x1e6] = 0x110;
  puVar1[0x1e9] = 0x10b0;
  puVar1[0x1e8] = 0x137;
  puVar1[0x1eb] = 0x1078;
  puVar1[0x1ea] = 0xf0;
  puVar1[0x1ed] = 0x1078;
  puVar1[0x1ec] = 0x13d;
  puVar1[0x1ef] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x1ee] = 0x56e;
  puVar1[0x1f1] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x1f0] = 0x1fa4;
  puVar1[499] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x1f2] = (char *)s_qwaveAddCallback_q__d___op____d__1150_20fd + 0x27;
  // String constant reference
  puVar1[0x1f5] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[500] = (char *)s_qwave_Next_Message_1150_21a8 + 4;
  // String constant reference
  puVar1[0x1f7] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x1f6] = (char *)s_qwavePlaying__d_1150_221b + 0xd;
  // String constant reference
  puVar1[0x1f9] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x1f8] = (char *)s_qwaveStop_p____d_chan____ld_1150_22b4 + 0xb;
  // String constant reference
  puVar1[0x1fb] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x1fa] = (char *)s_qwaveBlockDone__hdr____lx__buf___1150_22fb + 2;
  // String constant reference
  puVar1[0x1fd] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x1fc] = (char *)s_waveOutUnprepareHeader__line_____1150_2447 + 0x27;
  // String constant reference
  puVar1[0x1ff] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x1fe] = (char *)s_CreateEmptyWave__buf____d__s_1150_2594 + 0x1b;
  // String constant reference
  puVar1[0x201] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x200] = (char *)s_GetNextWaveBuf___ld_bytes_1150_26bb + 0x14;
  // String constant reference
  puVar1[0x203] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x202] = (char *)s_Unable_to_load_sound__d__d_1150_2922 + 0x16;
  // String constant reference
  puVar1[0x205] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x204] = (char *)s_LoadSpotList_1_1150_297b;
  // String constant reference
  puVar1[0x207] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x206] = (char *)s_Couldn_t_load_spot_list_1150_29b5 + 8;
  // String constant reference
  puVar1[0x209] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x208] = (char *)s_GetSpotList_2_1150_29cd + 8;
  // String constant reference
  puVar1[0x20b] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x20a] = (char *)s_Couldn_t_get_new_spot_list_1150_29db + 0xf;
  // String constant reference
  puVar1[0x20d] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x20c] = (char *)s_Memory_error__1150_2b18 + 8;
  // String constant reference
  puVar1[0x20f] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x20e] = (char *)s_stored_image_size_1150_2bea + 4;
  // String constant reference
  puVar1[0x211] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x210] = (char *)s_FreeSpriteCache_1150_2c42 + 0xd;
  // String constant reference
  puVar1[0x213] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x212] = (char *)s_UpdateSpriteRgnFromImage__sprite_1150_2d17 + 2;
  // String constant reference
  puVar1[0x215] = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
  // String constant reference
  puVar1[0x214] = (char *)s_sprite_id__hd_ResError_on_load_1150_2dca + 3;
  // String constant reference
  puVar1[0x217] = 0x10c0;
  puVar1[0x216] = 0x929;
  puVar1[0x219] = 0x10c0;
  puVar1[0x218] = 0x9c3;
  puVar1[0x21b] = 0x10c0;
  puVar1[0x21a] = 0x9fd;
  puVar1[0x21d] = 0x10c0;
  puVar1[0x21c] = 0xa3a;
  puVar1[0x21f] = 0x10c0;
  puVar1[0x21e] = 0xa6e;
  puVar1[0x221] = 0x10c0;
  puVar1[0x220] = 0xaa5;
  puVar1[0x223] = 0x10c0;
  puVar1[0x222] = 0xacf;
  puVar1[0x225] = 0x10c0;
  puVar1[0x224] = 0xafc;
  puVar1[0x227] = 0x10c0;
  puVar1[0x226] = 0xb3a;
  puVar1[0x229] = 0x10c0;
  puVar1[0x228] = 0xb6b;
  puVar1[0x22b] = 0x10c0;
  puVar1[0x22a] = 0xb96;
  puVar1[0x22d] = 0x10c0;
  puVar1[0x22c] = 0xc59;
  puVar1[0x22f] = 0x1050;
  puVar1[0x22e] = (char *)s_ScanRgnRects_1_1150_1297 + 7;
  // String constant reference
  puVar1[0x231] = 0x1050;
  puVar1[0x230] = (char *)s_MissingApi__1150_1330 + 5;
  // String constant reference
  puVar1[0x233] = 0x1050;
  puVar1[0x232] = (char *)s_Call_to_null_engine_api__1150_133c + 0x10;
  // String constant reference
  puVar1[0x235] = 0x1050;
  puVar1[0x234] = (char *)s_Call_to_null_engine_api__1150_1355 + 0x1a;
  // String constant reference
  puVar1[0x237] = 0x1050;
  puVar1[0x236] = (char *)s_GButtonOpForState_saving_bits_an_1150_13d6 + 3;
  // String constant reference
  puVar1[0x239] = 0x1050;
  puVar1[0x238] = 0x179c;
  puVar1[0x23b] = 0x1050;
  puVar1[0x23a] = 0x1878;
  puVar1[0x23d] = 0x1050;
  puVar1[0x23c] = 0x180c;
  puVar1[0x23f] = 0x1050;
  puVar1[0x23e] = (char *)s_global_already_allocated_1150_18dc + 0x10;
  // String constant reference
  puVar1[0x241] = 0x1050;
  puVar1[0x240] = 0x17d7;
  puVar1[0x243] = 0x1050;
  puVar1[0x242] = 0x18b5;
  puVar1[0x245] = 0x1050;
  puVar1[0x244] = 0x1847;
  puVar1[0x247] = 0x1050;
  puVar1[0x246] = (char *)s_System_Error_1150_1929;
  // String constant reference
  puVar1[0x249] = 0x1050;
  puVar1[0x248] = (char *)s_OpenActivityResFile__OpenResFile_1150_1954 + 8;
  // String constant reference
  puVar1[0x24b] = 0x1050;
  puVar1[0x24a] = (char *)s_Play_function_returned_kStatusEr_1150_1986 + 4;
  // String constant reference
  puVar1[0x24d] = 0x1018;
  puVar1[0x24c] = 0xc66;
  puVar1[0x24f] = 0x1018;
  puVar1[0x24e] = 0xc8a;
  puVar1[0x251] = 0x1018;
  puVar1[0x250] = 0xcb1;
  puVar1[0x253] = 0x1018;
  puVar1[0x252] = 0xffa;
  puVar1[0x255] = 0x1018;
  puVar1[0x254] = 0x102b;
  puVar1[599] = 0x1018;
  puVar1[0x256] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x1a;
  // String constant reference
  puVar1[0x259] = 0x1018;
  puVar1[600] = (char *)s_Call_to_null_engine_api__1150_133c + 0xe;
  // String constant reference
  puVar1[0x25b] = 0x1018;
  puVar1[0x25a] = 0x1378;
  puVar1[0x25d] = (char *)s_No_room_for_animation_record_1150_10ec + 4;
  // String constant reference
  puVar1[0x25c] = 0x5d4c;
  puVar1[0x25f] = 0x1018;
  puVar1[0x25e] = (char *)s_AdjustColorTable_indicates_ctbl_a_1150_14b0 + 0x28;
  // String constant reference
  puVar1[0x261] = 0x1018;
  puVar1[0x260] = (char *)s_MS_Sans_Serif_1150_1526 + 5;
  // String constant reference
  puVar1[0x263] = 0x1018;
  puVar1[0x262] = 0x15f9;
  puVar1[0x265] = (char *)s_No_room_for_animation_record_1150_10ec + 0x14;
  // String constant reference
  puVar1[0x264] = 0x92d;
  puVar1[0x267] = (char *)s_No_room_for_animation_record_1150_10ec + 0x14;
  // String constant reference
  puVar1[0x266] = 0xb11;
  puVar1[0x269] = 0x1018;
  puVar1[0x268] = 0xcd6;
  puVar1[0x26b] = 0x1018;
  puVar1[0x26a] = 0xcf9;
  puVar1[0x26d] = 0x1018;
  puVar1[0x26c] = 0xda4;
  puVar1[0x26f] = 0x1018;
  puVar1[0x26e] = 0xe16;
  puVar1[0x271] = (char *)s_No_room_for_animation_record_1150_10ec + 0x14;
  // String constant reference
  puVar1[0x270] = 0x463;
  puVar1[0x273] = 0x1078;
  puVar1[0x272] = 0x223;
  puVar1[0x275] = 0x1078;
  puVar1[0x274] = 0x266;
  puVar1[0x277] = 0x1078;
  puVar1[0x276] = 0x1ca;
  puVar1[0x279] = 0x1080;
  puVar1[0x278] = 0x9b9;
  puVar1[0x27b] = (char *)s_No_room_for_animation_record_1150_10ec + 0x14;
  // String constant reference
  puVar1[0x27a] = 0x44e;
  puVar1[0x27d] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x27c] = 0xd6;
  puVar1[0x27f] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x27e] = 0x158;
  puVar1[0x281] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x280] = 0x1ad;
  puVar1[0x283] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x282] = 0x1fd;
  puVar1[0x285] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x284] = 0x256;
  puVar1[0x287] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x286] = 0x27d;
  puVar1[0x289] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x288] = 0x312;
  puVar1[0x28b] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x28a] = 0x3a2;
  puVar1[0x28d] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x28c] = 0x3f2;
  puVar1[0x28f] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x28e] = 0x457;
  puVar1[0x291] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x290] = 0x9e;
  puVar1[0x293] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x292] = 0xbdd;
  puVar1[0x295] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x294] = 0xc07;
  puVar1[0x297] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x296] = 0x809;
  puVar1[0x299] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x298] = 0x985;
  puVar1[0x29b] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x29a] = 0x836;
  puVar1[0x29d] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  puVar1[0x29c] = 0x9b8;
  puVar1[0x29f] = 0x10a0;
  puVar1[0x29e] = (char *)s_Memory_error__1150_1416 + 1;
  // String constant reference
  puVar1[0x2a1] = 0x10a0;
  puVar1[0x2a0] = (char *)s_BEGIN_NEW_1150_143a + 1;
  // String constant reference
  puVar1[0x2a3] = 0x10a0;
  puVar1[0x2a2] = (char *)s_END_DISPOSE_1150_145c + 3;
  // String constant reference
  puVar1[0x2a5] = 0x10a0;
  puVar1[0x2a4] = (char *)s_GButtonOpForState_saving_bits_an_1150_13d6 + 2;
  // String constant reference
  puVar1[0x2a7] = 0x10a0;
  puVar1[0x2a6] = (char *)s_END_SHOW_1150_1480 + 3;
  // String constant reference
  puVar1[0x2a9] = 0x10a0;
  puVar1[0x2a8] = 0x149a;
  puVar1[0x2ab] = 0x10a0;
  puVar1[0x2aa] = (char *)s_AdjustColorTable_indicates_ctbl_a_1150_14b0 + 1;
  // String constant reference
  puVar1[0x2ad] = 0x1050;
  puVar1[0x2ac] = (char *)s_attempt_to_use_script___s__havin_1150_1a7d + 0x48;
  // String constant reference
  puVar1[0x2af] = 0x10a8;
  puVar1[0x2ae] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x14;
  // String constant reference
  puVar1[0x2b1] = 0x10c0;
  puVar1[0x2b0] = 0xe35;
  puVar1[0x2b3] = 0x10c0;
  puVar1[0x2b2] = 0xede;
  puVar1[0x2b5] = 0x10c8;
  puVar1[0x2b4] = 0xce;
  puVar1[0x2b7] = (char *)s_No_room_for_animation_record_1150_10ec + 0x14;
  // String constant reference
  puVar1[0x2b6] = 0x7b9;
  puVar1[0x2b9] = (char *)s_No_room_for_animation_record_1150_10ec + 0x14;
  // String constant reference
  puVar1[0x2b8] = 0x7d7;
  puVar1[699] = (char *)s_No_room_for_animation_record_1150_10ec + 0x14;
  // String constant reference
  puVar1[0x2ba] = 0x79b;
  puVar1[0x2bd] = (char *)s_No_room_for_animation_record_1150_10ec + 0x14;
  // String constant reference
  puVar1[700] = 0x7f5;
  puVar1[0x2bf] = (char *)s_No_room_for_animation_record_1150_10ec + 0x14;
  // String constant reference
  puVar1[0x2be] = 0x813;
  puVar1[0x2c1] = (char *)s_NewAnimation_1_1150_1109 + 7;
  // String constant reference
  puVar1[0x2c0] = (char *)s_global_already_allocated_1150_18dc + 9;
  // String constant reference
  puVar1[0x2c3] = (char *)s_NewAnimation_1_1150_1109 + 7;
  // String constant reference
  puVar1[0x2c2] = 0x1800;
  puVar1[0x2c5] = (char *)s_NewAnimation_1_1150_1109 + 7;
  // String constant reference
  puVar1[0x2c4] = 0x17cb;
  puVar1[0x2c7] = (char *)s_NewAnimation_1_1150_1109 + 7;
  // String constant reference
  puVar1[0x2c6] = 0x1784;
  puVar1[0x2c9] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
  // String constant reference
  puVar1[0x2c8] = (char *)s_BEGIN_HIDE_1150_1475 + 7;
  // String constant reference
  puVar1[0x2cb] = 0x1048;
  puVar1[0x2ca] = (char *)s_Sorry__a_file_needed_for_the_ope_1150_1dcc + 0x5d;
  // String constant reference
  puVar1[0x2cd] = (char *)s_No_room_for_animation_record_1150_10ec + 0x14;
  // String constant reference
  puVar1[0x2cc] = 0xe31;
  puVar1[0x2cf] = 0x1018;
  puVar1[0x2ce] = 0x178f;
  puVar1[0x2d1] = 0x1018;
  puVar1[0x2d0] = 0x17b6;
  puVar1[0x2d3] = 0x1018;
  puVar1[0x2d2] = 0x17dd;
  puVar1[0x2d5] = 0x1018;
  puVar1[0x2d4] = 0x1800;
  puVar1[0x2d7] = 0x1018;
  puVar1[0x2d6] = 0x1821;
  puVar1[0x2d9] = 0x1018;
  puVar1[0x2d8] = 0x1842;
  puVar1[0x2db] = 0x1018;
  puVar1[0x2da] = 0x1865;
  puVar1[0x2dd] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
  // String constant reference
  puVar1[0x2dc] = 0xe33;
  puVar1[0x2df] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
  // String constant reference
  puVar1[0x2de] = 0xe6c;
  puVar1[0x2e1] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
  // String constant reference
  puVar1[0x2e0] = 0x103c;
  return;
}



