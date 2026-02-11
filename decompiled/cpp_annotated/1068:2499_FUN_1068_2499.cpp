//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:2499_FUN_1068_2499.c
// Function: 1068:2499_FUN_1068_2499
// Address: 1068:2499
// Segment: 1068 - Unknown segment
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

/* Function: FUN_1068_2499 at 1068:2499 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1068_2499(char *param_1,char *param_2,char *param_3,char *param_4,long param_5,long param_6)

{
  char *pcVar1;
  undefined4 uVar2;
  undefined2 *puVar3;
  int *piVar4;
  ulong uVar5;
  bool bVar6;
  char *pcVar7;
  int iVar8;
  char *pcVar9;
  uint uVar10;
  uint uVar11;
  int iVar12;
  long lVar13;
  char *in_EDX;
  // Register variable - x86 register passed by caller
  long lVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  char *pcVar17;
  char *pcVar18;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  long local_ce;
  long local_ca;
  undefined4 local_c6;
  undefined4 local_c2;
  undefined4 local_be;
  undefined4 local_ba;
  undefined4 local_b6;
  undefined4 local_b2;
  long local_ae;
  long local_aa;
  long local_a6;
  undefined4 local_a2;
  long local_9e;
  undefined4 local_9a;
  undefined4 local_96;
  undefined1 local_92;
  char cStack_91;
  char *local_90;
  char *local_8c;
  undefined1 local_88;
  char cStack_87;
  char *pcStack_86;
  undefined1 local_84;
  char cStack_83;
  char *local_82;
  char local_7e;
  char local_7d;
  char *local_7c;
  long local_78;
  undefined4 local_74;
  undefined4 local_70;
  char local_6b;
  undefined4 local_6a;
  long local_66;
  long local_62;
  undefined4 local_5e;
  char *local_5a;
  char *local_56;
  char *local_52;
  char *local_4e;
  undefined4 local_4a;
  int local_46;
  int local_42;
  int local_40;
  long local_3e;
  long local_3a;
  undefined4 local_36;
  long local_32;
  undefined2 local_2e;
  char *local_22;
  char *pcStack_20;
  char *pcStack_1e;
  char *pcStack_1c;
  undefined4 uStack_1a;
  char *pcStack_16;
  char *pcStack_14;
  char *pcStack_12;
  undefined4 local_10;
  char *local_c;
  long *plStack_a;
  char *pcVar19;
  
  FUN_1000_41cb();
  pcVar9 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
  // String constant reference
  FUN_1138_0000();
  plStack_a = &local_32;
  local_10._2_2_ = (char *)param_4;
  local_c = (char *)((ulong)param_4 >> 0x10);
  local_10._0_2_ = param_1._2_2_;
  pcStack_12 = (char *)param_1;
  pcStack_14 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
  // String constant reference
  pcStack_16 = (char *)s_Wave_error___u__d_1150_24ba + 0x11;
  // String constant reference
  pcVar7 = (char *)FUN_1068_14ba();
  local_36 = (char *)CONCAT22((char *)in_EDX,pcVar7);
  uVar15 = (undefined2)((ulong)param_6 >> 0x10);
  if (param_6 == 0) {
    local_3a = 0;
  }
  else {
    local_3a = *(long *)((int)param_6 + 0xc) - *(long *)((int)param_6 + 4);
  }
  local_b2 = 0xffffd8f0;
  local_b6 = 0xffffd8f0;
  local_aa = -10000;
  local_ae = -10000;
  local_a6 = -10000;
  local_a2 = 0xffffd8f0;
  local_52 = param_4 + -local_32;
  if (param_3 == (char *)0x0) {
    param_2 = (char *)0x0;
  }
  if (*(char **)((char *)param_1 + 0x1d) == param_4) {
    if (*(long *)((char *)param_1 + 0x10) == 0) {
      plStack_a = (long *)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20);
      // String constant reference
      local_c = (char *)s_RotPrepBufs___ld_bytes_1150_2564 + 0xd;
      // String constant reference
      iVar8 = FUN_1068_0c92();
    }
    else {
      in_EDX = (char *)(ulong)*(uint *)((char *)param_1 + 0x12);
      iVar8 = *(int *)((char *)param_1 + 0x10);
    }
    if (iVar8 != 0 || (char *)in_EDX != (char *)0x0) goto LAB_1068_25b6;
    plStack_a = (long *)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20);
    // String constant reference
    local_c = (char *)s_RotPrepBufs__ERROR__s__d_1150_257b + 7;
    // String constant reference
    iVar8 = FUN_1068_0bad();
    pcVar7 = (char *)in_EDX;
    local_70 = CONCAT22(pcVar7,iVar8);
    if (*(long *)(iVar8 + 0x10) == 0) {
      plStack_a = (long *)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20);
      // String constant reference
      local_c = (char *)s_CreateEmptyWave__buf____d__s_1150_2594 + 0x19;
      // String constant reference
      iVar8 = FUN_1068_0c92();
    }
    else {
      in_EDX = (char *)(ulong)*(uint *)(iVar8 + 0x12);
      iVar8 = *(int *)(iVar8 + 0x10);
    }
    if (iVar8 == 0 && (char *)in_EDX == (char *)0x0) goto LAB_1068_25b6;
  }
  else {
LAB_1068_25b6:
    if (param_2 != (char *)0x0) {
      if (((char *)param_3 + (int)(char *)param_2)[-1] == '\r') {
        plStack_a = (long *)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20);
        // String constant reference
        local_c = (char *)s_Unable_to_allocate_gNextSNDBlock_1150_25c6 + 0x18;
        // String constant reference
        pcVar7 = (char *)FUN_1068_0ea7();
        local_74 = (char *)CONCAT22((char *)in_EDX,pcVar7);
        plStack_a = (long *)((ulong)local_36 >> 0x10);
        local_c = (char *)local_36;
        local_c[0x42] = '\x01';
        local_10._2_2_ = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
        // String constant reference
        local_10._0_2_ = (char *)s_qwPREP__IsBadHugeReadPtr_bBuf__l_1150_25ed + 0x11;
        // String constant reference
        FUN_1068_3cdd();
        uVar15 = (undefined2)((ulong)local_36 >> 0x10);
        pcVar7 = (char *)local_36;
        if (*(long *)(pcVar7 + 0x10) == 0) {
          plStack_a = (long *)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20);
          // String constant reference
          local_c = (char *)s_qwPREP__cb____d__buf____d__chan___1150_2610 + 0x13;
          // String constant reference
          uVar15 = FUN_1068_0c92();
        }
        else {
          in_EDX = (char *)(ulong)*(uint *)(pcVar7 + 0x12);
          uVar15 = *(undefined2 *)(pcVar7 + 0x10);
        }
        local_c = (char *)in_EDX;
        local_78 = CONCAT22(local_c,uVar15);
        if (local_78 == 0) {
          plStack_a = (long *)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20);
          // String constant reference
          local_c = (char *)s_CloseMoviSnd__gMovieSoundPlaying_1150_27f8 + 0x23;
          // String constant reference
          FUN_1068_10a6();
        }
        else {
          plStack_a = (long *)(char *)local_74;
          local_10._0_2_ = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
          // String constant reference
          pcStack_12 = (char *)s___IsBadHugeReadPtr__dataBuf2__da_1150_263c + 0xb;
          // String constant reference
          local_10._2_2_ = (char *)uVar15;
          FUN_1068_0a46();
          pcVar7 = (char *)in_EDX;
          if (*(long *)((char *)param_1 + 0x31) != 0) {
            plStack_a = (long *)((char *)s___IsBadHugeReadPtr__dataBuf2__da_1150_263c + 0x22);
            // String constant reference
            pcVar9 = (char *)FUN_1000_415e();
            pcVar19 = (char *)CONCAT22(pcVar7,pcVar9);
            if (pcVar9 != (char *)0x0 || pcVar7 != (char *)0x0) {
              local_22 = (char *)0xe;
              local_7c = pcVar19;
              if (pcVar19 == (char *)0x0) {
                plStack_a = (long *)((char *)s_Copying_Chan__d__gPWaveBuf_num___1150_2674 + 0x1c);
                // String constant reference
                pcVar9 = (char *)FUN_1000_415e();
                local_7c = (char *)CONCAT22(pcVar7,pcVar9);
                pcVar19 = (char *)0x181000;
              }
              if (pcVar9 != (char *)0x0 || pcVar7 != (char *)0x0) {
                uVar15 = (undefined2)((ulong)local_7c >> 0x10);
                pcVar9 = (char *)local_7c;
                pcVar1 = pcVar9 + 4;
                pcVar1[0] = -0x10;
                pcVar1[1] = -0x28;
                pcVar1[2] = -1;
                pcVar1[3] = -1;
                local_7c[0] = -0x10;
                local_7c[1] = -0x28;
                local_7c[2] = -1;
                local_7c[3] = -1;
                pcVar1 = pcVar9 + 0xc;
                pcVar1[0] = -0x10;
                pcVar1[1] = -0x28;
                pcVar1[2] = -1;
                pcVar1[3] = -1;
                pcVar1 = pcVar9 + 8;
                pcVar1[0] = -0x10;
                pcVar1[1] = -0x28;
                pcVar1[2] = -1;
                pcVar1[3] = -1;
                pcVar1 = pcVar9 + 0x10;
                pcVar1[0] = -0x10;
                pcVar1[1] = -0x28;
                pcVar1[2] = -1;
                pcVar1[3] = -1;
                pcVar1 = pcVar9 + 0x14;
                pcVar1[0] = -0x10;
                pcVar1[1] = -0x28;
                pcVar1[2] = -1;
                pcVar1[3] = -1;
              }
              local_22 = (char *)0x6;
            }
            uVar10 = (uint)((ulong)pcVar19 >> 0x10);
            in_EDX = (char *)(ulong)uVar10;
            uVar15 = (undefined2)((ulong)local_74 >> 0x10);
            *(uint *)((char *)local_74 + 0x33) = uVar10;
            *(char **)((char *)local_74 + 0x31) = (char *)pcVar19;
            plStack_a = *(long **)((char *)param_1 + 0x33);
            local_c = *(char **)((char *)param_1 + 0x31);
            local_10._2_2_ = (char *)0x1000;
            pcVar9 = (char *)0x1000;
            local_10._0_2_ = (char *)s_waveOutPrepareHeader__line____d_c_1150_26fa + 0x24;
            // String constant reference
            FUN_1000_480f();
          }
          local_ca = -10000;
          local_ce = -10000;
          local_c2 = 0xffffd8f0;
          local_c6 = 0xffffd8f0;
          local_be = 0xffffd8f0;
          local_ba = 0xffffd8f0;
          plStack_a = &local_ce;
          local_c = local_74._2_2_;
          local_10._2_2_ = (char *)local_74;
          pcStack_12 = (char *)s_qwPLAY__waveOutWrite_ERROR__hdr___1150_2736 + 0x2c;
          // String constant reference
          local_10._0_2_ = pcVar9;
          FUN_1068_1980();
          if (local_ce != -10000) {
            plStack_a = (long *)local_74._2_2_;
            local_c = (char *)local_74;
            local_10._0_2_ = (char *)s_qwPLAY__waveOutWrite_ERROR__hdr___1150_2736 + 0x49;
            // String constant reference
            local_10._2_2_ = pcVar9;
            FUN_1068_18e0();
          }
          if (local_ca != -10000) {
            plStack_a = (long *)local_74._2_2_;
            local_c = (char *)local_74;
            local_10._0_2_ = (char *)s_qwPLAY__hdr____lx__count____d__b_1150_2799 + 3;
            // String constant reference
            local_10._2_2_ = pcVar9;
            FUN_1068_1930();
          }
          local_4a = (char *)*(undefined4 *)((int)local_78 + 0x2d);
          local_c = (char *)s_qwPLAY__hdr____lx__count____d__b_1150_2799 + 0x1c;
          // String constant reference
          plStack_a = (long *)pcVar9;
          uVar10 = FUN_1068_138a();
          uVar5 = (long)in_EDX << 0x10;
          plStack_a = (long *)local_4a._2_2_;
          local_c = (char *)local_4a;
          local_10._0_2_ = (char *)s_qwPLAY__hdr____lx__count____d__b_1150_2799 + 0x35;
          // String constant reference
          local_10._2_2_ = pcVar9;
          uVar11 = FUN_1030_0ed2();
          in_EDX = (char *)((uVar10 | uVar5) - ((ulong)uVar11 | (long)in_EDX << 0x10));
          local_4e = (char *)(*(long *)((char *)local_4a + 0x40) - (long)in_EDX);
          local_c = (char *)0x0;
          plStack_a = (long *)0x0;
          local_10._0_2_ = (char *)0x0;
          local_10._2_2_ = (char *)0x0;
          pcStack_14 = (char *)0x0;
          pcStack_12 = (char *)0x0;
          uStack_1a._2_2_ = (char *)0x0;
          pcStack_16 = (char *)0x0;
          uStack_1a._0_2_ = local_74._2_2_;
          pcStack_1c = (char *)local_74;
          pcStack_1e = (char *)0x1030;
          pcStack_20 = (char *)s_CloseMoviSnd__gMovieSoundPlaying_1150_27f8 + 0x12;
          // String constant reference
          FUN_1068_2499();
          pcVar9 = (char *)0x1030;
        }
        goto LAB_1068_2839;
      }
    }
  }
  if (param_2 != (char *)0x0) {
    plStack_a = (long *)local_36._2_2_;
    local_c = (char *)local_36;
    local_10._2_2_ = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
    // String constant reference
    local_10._0_2_ = (char *)s_PlayMoviSndBufferWin_flag____d__l_1150_282d + 9;
    // String constant reference
    FUN_1068_3cdd();
  }
LAB_1068_2839:
  uVar15 = (undefined2)((ulong)local_36 >> 0x10);
  pcVar7 = (char *)local_36;
  if (*(long *)(pcVar7 + 0xc) == 0) {
    local_c = (char *)s_waveOutPrepareHeader__line____d_c_1150_2857 + 4;
    // String constant reference
    plStack_a = (long *)pcVar9;
    iVar8 = FUN_1068_0d30();
  }
  else {
    in_EDX = (char *)(ulong)*(uint *)(pcVar7 + 0xe);
    iVar8 = *(int *)(pcVar7 + 0xc);
  }
  if (iVar8 != 0 || (char *)in_EDX != (char *)0x0) {
    uVar15 = (undefined2)((ulong)local_36 >> 0x10);
    pcVar7 = (char *)local_36;
    if (*(long *)(pcVar7 + 0xc) == 0) {
      local_c = (char *)s_waveOutPrepareHeader__line____d_c_1150_2857 + 0x2d;
      // String constant reference
      plStack_a = (long *)pcVar9;
      pcVar7 = (char *)FUN_1068_0d30();
    }
    else {
      in_EDX = (char *)(ulong)*(uint *)(pcVar7 + 0xe);
      pcVar7 = *(char **)(pcVar7 + 0xc);
    }
    local_36 = (char *)CONCAT22((char *)in_EDX,pcVar7);
    local_52 = local_52 + -*(long *)(pcVar7 + 0x1d);
  }
  do {
    while( true ) {
      plStack_a = (long *)pcVar9;
      if (local_36 == (char *)0x0) {
        if (param_5 != 0) {
          local_c = (char *)s_SVSyncMessages_1150_3c9a + 0xe;
          // String constant reference
          FUN_1030_094a();
        }
        *(undefined2 *)0x14 = local_2e;
        return;
      }
      uVar15 = (undefined2)((ulong)local_36 >> 0x10);
      pcVar7 = (char *)local_36;
      if (*(long *)(pcVar7 + 0x10) == 0) {
        local_c = (char *)s_qwaveAddMacSND__lx__lx__1150_28a9 + 0x15;
        // String constant reference
        pcVar7 = (char *)FUN_1068_0c92();
      }
      else {
        in_EDX = (char *)(ulong)*(uint *)(pcVar7 + 0x12);
        pcVar7 = *(char **)(pcVar7 + 0x10);
      }
      local_74 = (char *)CONCAT22((char *)in_EDX,pcVar7);
      local_4a = *(char **)((char *)local_36 + 0x2d);
      local_c = (char *)s_qwADD__fid____d__snd____d__callb_1150_28c1 + 0x1c;
      // String constant reference
      plStack_a = (long *)pcVar9;
      uVar10 = FUN_1068_138a();
      uVar5 = (long)in_EDX << 0x10;
      plStack_a = (long *)local_4a._2_2_;
      local_c = (char *)local_4a;
      local_10._0_2_ = (char *)s_qwADD__fid____d__snd____d__callb_1150_28c1 + 0x35;
      // String constant reference
      local_10._2_2_ = pcVar9;
      uVar11 = FUN_1030_0ed2();
      local_4e = (char *)(*(long *)((char *)local_4a + 0x40) -
                         ((uVar10 | uVar5) - ((ulong)uVar11 | (long)in_EDX << 0x10)));
                         // Register variable - x86 register passed by caller
      plStack_a = &local_b6;
      local_c = (char *)local_36._2_2_;
      local_10._2_2_ = (char *)local_36;
      local_10._0_2_ = (char *)0x1030;
      pcStack_12 = (char *)s_Unable_to_load_sound__d__d_1150_2922 + 6;
      // String constant reference
      FUN_1068_1980();
      lVar14 = local_ae;
      if (local_ae == -10000) {
        lVar14 = 0;
      }
      lVar13 = local_aa;
      if (local_aa == -10000) {
        lVar13 = 0;
      }
      lVar14 = lVar14 + lVar13;
      local_3e = local_3a - lVar14;
      uVar15 = (undefined2)((ulong)local_36 >> 0x10);
      pcVar9 = (char *)local_36;
      if (*(long *)(pcVar9 + 0xc) == 0) {
        plStack_a = (long *)0x1030;
        local_c = (char *)s_LoadSpotList_1_1150_297b + 0xe;
        // String constant reference
        iVar12 = FUN_1068_0d30();
        iVar8 = (int)lVar14;
      }
      else {
        iVar8 = *(int *)(pcVar9 + 0xe);
        iVar12 = *(int *)(pcVar9 + 0xc);
      }
      if (iVar12 == 0 && iVar8 == 0) {
        lVar14 = local_a6;
        if (local_a6 == -10000) {
          lVar14 = 0;
        }
        local_3e = local_3e - lVar14;
      }
      pcStack_14 = (char *)((ulong)local_36 >> 0x10);
      pcStack_16 = (char *)local_36;
      if (*(long *)(pcStack_16 + 0x1d) < 0x101) {
        local_62 = *(long *)(pcStack_16 + 0x1d);
      }
      else {
        local_62 = 0x100;
      }
      plStack_a = (long *)(uint)(*(long *)(pcStack_16 + 0x1d) == local_62);
      local_10._2_2_ = (char *)local_62;
      local_c = (char *)((ulong)local_62 >> 0x10);
      if (*(long *)(pcStack_16 + 0x43) == 0) {
        in_EDX = (char *)0x0;
        pcStack_12 = (char *)0x0;
      }
      else {
        puVar3 = *(undefined2 **)(pcStack_16 + 0x43);
        in_EDX = (char *)(ulong)(uint)((undefined2 *)puVar3)[1];
        pcStack_12 = (char *)*puVar3;
      }
      local_10._0_2_ = (char *)in_EDX;
      pcStack_16 = pcStack_16 + 0x35;
      uStack_1a._0_2_ = (char *)local_4e;
      uStack_1a._2_2_ = (char *)((ulong)local_4e >> 0x10);
      pcStack_1c = local_4a._2_2_;
      pcStack_1e = (char *)local_4a;
      pcStack_20 = (char *)0x1030;
      pcVar9 = (char *)0x1090;
      local_22 = (char *)s_GetSpotList_4_1150_2a21 + 3;
      // String constant reference
      FUN_1090_0860();
      local_78 = (long)local_46;
      if (*(int *)((char *)local_4a + 0x2e) != 0) {
        local_78 = 0;
      }
      plStack_a = (long *)local_36._2_2_;
      local_c = (char *)local_36;
      local_10._2_2_ = (char *)0x1090;
      local_10._0_2_ = (char *)s_No_list_of_spots__1150_2a4c + 10;
      // String constant reference
      FUN_1068_1818();
      pcVar7 = (char *)local_36;
      uVar15 = (undefined2)((ulong)local_36 >> 0x10);
      if ((local_3e < 1) || ((*(long *)(pcVar7 + 0x1d) == local_62 && (local_46 <= local_3e))))
      break;
      plStack_a = (long *)(undefined2)local_3e;
      local_10._2_2_ = (char *)local_62;
      local_c = (char *)((ulong)local_62 >> 0x10);
      puVar3 = *(undefined2 **)(pcVar7 + 0x43);
      local_10._0_2_ = (char *)((undefined2 *)puVar3)[1];
      pcStack_12 = (char *)*puVar3;
      pcStack_16 = pcVar7 + 0x35;
      uStack_1a._0_2_ = (char *)local_4e;
      uStack_1a._2_2_ = (char *)((ulong)local_4e >> 0x10);
      pcStack_1c = local_4a._2_2_;
      pcStack_1e = (char *)local_4a;
      pcStack_20 = (char *)0x1090;
      local_22 = (char *)s_No_spot_with_requested_id_1150_2aad + 3;
      // String constant reference
      pcStack_14 = (char *)uVar15;
      pcVar9 = (char *)FUN_1090_0d5d();
      local_5a = (char *)CONCAT22((char *)in_EDX,pcVar9);
      uVar15 = (undefined2)((ulong)local_36 >> 0x10);
      uVar2 = *(undefined4 *)((char *)local_36 + 0x1d);
      local_c = (char *)uVar2;
      plStack_a = (long *)((ulong)uVar2 >> 0x10);
      puVar3 = *(undefined2 **)((char *)local_36 + 0x43);
      local_10._2_2_ = (char *)((undefined2 *)puVar3)[1];
      local_10._0_2_ = (char *)*puVar3;
      pcStack_12 = (char *)0x1090;
      pcStack_14 = (char *)s_Memory_error__1150_2ad1 + 6;
      // String constant reference
      pcVar9 = (char *)FUN_1068_232f();
      local_56 = (char *)CONCAT22((char *)in_EDX,pcVar9);
      if (local_56 == (char *)0x0) {
        local_56 = local_5a;
      }
      if ((long)local_56 < (long)local_5a) {
        plStack_a = (long *)0x0;
        local_10._2_2_ = (char *)local_56;
        local_c = (char *)((ulong)local_56 >> 0x10);
        pcStack_14 = (char *)((ulong)local_36 >> 0x10);
        puVar3 = *(undefined2 **)((char *)local_36 + 0x43);
        local_10._0_2_ = (char *)((undefined2 *)puVar3)[1];
        pcStack_12 = (char *)*puVar3;
        pcStack_16 = (char *)local_36 + 0x35;
        uStack_1a._0_2_ = (char *)local_4e;
        uStack_1a._2_2_ = (char *)((ulong)local_4e >> 0x10);
        pcStack_1c = local_4a._2_2_;
        pcStack_1e = (char *)local_4a;
        pcStack_20 = (char *)0x1090;
        local_22 = (char *)s_DisposeSpotList_2_1150_2b26 + 5;
        // String constant reference
        FUN_1090_0860();
      }
      pcVar9 = (char *)0x1090;
      local_52 = local_52 + (long)local_56;
      plStack_a = (long *)((ulong)local_36 >> 0x10);
      local_c = (char *)local_36;
      if (((long)local_56 < *(long *)(local_c + 0x1d)) || (local_52 == param_4)) {
        local_10._2_2_ = (char *)0x1090;
        local_10._0_2_ = (char *)0x2b5d;
        FUN_1068_3cdd();
        plStack_a = (long *)((ulong)local_36 >> 0x10);
        local_c = (char *)local_36;
        if ((long)local_46 < *(long *)(local_c + 0x3e)) {
          *(long *)(local_c + 0x3e) = (long)local_46;
        }
        local_10._2_2_ = (char *)0x1090;
        local_10._0_2_ = (char *)s__s_total__g___ld_sprites__avg__g_1150_2b7b + 0x15;
        // String constant reference
        FUN_1068_1878();
      }
      uVar15 = (undefined2)((ulong)local_36 >> 0x10);
      pcVar7 = (char *)local_36;
      if (*(long *)(pcVar7 + 0x10) == 0) {
        plStack_a = (long *)0x1090;
        local_c = (char *)s_A____0___ld_1150_2ba1 + 0x14;
        // String constant reference
        pcVar7 = (char *)FUN_1068_0c92();
      }
      else {
        in_EDX = (char *)(ulong)*(uint *)(pcVar7 + 0x12);
        pcVar7 = *(char **)(pcVar7 + 0x10);
      }
      local_36 = (char *)CONCAT22((char *)in_EDX,pcVar7);
    }
    local_7c = (char *)(local_3e - local_46);
    in_EDX = local_7c;
    if (*(long *)(pcVar7 + 0x1d) == 0) {
LAB_1068_2c45:
      local_7d = '\x01';
    }
    else {
      piVar4 = *(int **)(pcVar7 + 0x43);
      in_EDX = (char *)(ulong)(uint)((int *)piVar4)[1];
      local_7e = *(char *)(*(int *)(pcVar7 + 0x1d) + *piVar4 + -1);
      if (((local_7e == ' ') || (local_7e == '\t')) || (local_7e == '\r')) {
        bVar6 = true;
      }
      else {
        bVar6 = false;
      }
      if (bVar6) goto LAB_1068_2c45;
      piVar4 = *(int **)(pcVar7 + 0x43);
      in_EDX = (char *)(ulong)(uint)((int *)piVar4)[1];
      if (*(char *)(*(int *)(pcVar7 + 0x1d) + *piVar4 + -1) == -6) goto LAB_1068_2c45;
      local_7d = '\0';
    }
    if ((param_2 == (char *)0x0) || (local_52 + *(long *)(pcVar7 + 0x1d) != param_4)) {
      pcVar18 = (char *)local_74;
      pcVar17 = (char *)((ulong)local_74 >> 0x10);
      if ((local_74 == (char *)0x0) || (*(long *)(pcVar18 + 0x1d) != 0)) {
        if (local_74 == (char *)0x0) {
          local_52 = local_52 + *(long *)(pcVar7 + 0x1d);
          local_36 = local_74;
        }
        else {
          local_84 = (undefined1)((ulong)local_4a >> 0x10);
          cStack_83 = (char)((ulong)local_4a >> 0x18);
          pcStack_86 = (char *)local_4a;
          for (local_82 = local_4e + -*(long *)(pcVar7 + 0x1d);
              (*(long *)(pcStack_86 + 8) != 0 && ((long)local_82 < 1));
              local_82 = local_82 + *(long *)(pcStack_86 + 0x40)) {
            pcVar19 = *(char **)(pcStack_86 + 8);
            pcStack_86 = (char *)pcVar19;
            local_84 = (undefined1)((ulong)pcVar19 >> 0x10);
            cStack_83 = (char)((ulong)pcVar19 >> 0x18);
          }
          uStack_1a._0_2_ = (char *)local_82;
          uStack_1a._2_2_ = (char *)((ulong)local_82 >> 0x10);
          pcStack_14 = pcVar17;
          if (local_3e < 1) {
            local_5a = *(char **)(pcVar18 + 0x1d);
            plStack_a = (long *)0x0;
            local_10._2_2_ = (char *)local_5a;
            local_c = (char *)((ulong)local_5a >> 0x10);
            puVar3 = *(undefined2 **)(pcVar18 + 0x43);
            local_10._0_2_ = (char *)((undefined2 *)puVar3)[1];
            pcStack_12 = (char *)*puVar3;
            pcStack_16 = pcVar18 + 0x35;
            pcStack_1c = (char *)CONCAT11(cStack_83,local_84);
            pcStack_1e = pcStack_86;
            pcStack_20 = (char *)0x1090;
            local_22 = (char *)s_Allocation_after_CleanUpMemoryMa_1150_374f + 0x24;
            // String constant reference
            local_56 = local_5a;
            FUN_1090_0860();
          }
          else {
            plStack_a = (long *)(char *)local_7c;
            local_10._2_2_ = (char *)*(char **)(pcVar18 + 0x1d);
            local_c = (char *)((ulong)*(char **)(pcVar18 + 0x1d) >> 0x10);
            if (*(long *)(pcVar18 + 0x43) == 0) {
              in_EDX = (char *)0x0;
              pcStack_12 = (char *)0x0;
            }
            else {
              puVar3 = *(undefined2 **)(pcVar18 + 0x43);
              in_EDX = (char *)(ulong)(uint)((undefined2 *)puVar3)[1];
              pcStack_12 = (char *)*puVar3;
            }
            local_10._0_2_ = (char *)in_EDX;
            pcStack_16 = pcVar18 + 0x35;
            pcStack_1c = (char *)CONCAT11(cStack_83,local_84);
            pcStack_1e = pcStack_86;
            pcStack_20 = (char *)0x1090;
            local_22 = (char *)s_WinMain_1150_35a0 + 4;
            // String constant reference
            pcVar9 = (char *)FUN_1090_0d5d();
            local_5a = (char *)CONCAT22((char *)in_EDX,pcVar9);
            uVar15 = (undefined2)((ulong)local_74 >> 0x10);
            pcVar9 = (char *)local_74;
            pcVar19 = local_5a;
            if ((long)local_5a < *(long *)(pcVar9 + 0x1d)) {
              local_c = (char *)*(undefined4 *)(pcVar9 + 0x1d);
              plStack_a = (long *)((ulong)*(undefined4 *)(pcVar9 + 0x1d) >> 0x10);
              if (*(long *)(pcVar9 + 0x43) == 0) {
                in_EDX = (char *)0x0;
                local_10._0_2_ = (char *)0x0;
              }
              else {
                puVar3 = *(undefined2 **)(pcVar9 + 0x43);
                in_EDX = (char *)(ulong)(uint)((undefined2 *)puVar3)[1];
                local_10._0_2_ = (char *)*puVar3;
              }
              local_10._2_2_ = (char *)in_EDX;
              pcStack_12 = (char *)0x1090;
              pcStack_14 = (char *)s_this_application_could_not_find_t_1150_35c0 + 0x2c;
              // String constant reference
              pcVar9 = (char *)FUN_1068_232f();
              pcVar19 = (char *)CONCAT22((char *)in_EDX,pcVar9);
            }
            local_56 = pcVar19;
            if ((local_56 == (char *)0x0) && (*(char **)((char *)local_74 + 0x1d) == local_5a)) {
              local_56 = *(char **)((char *)local_74 + 0x1d);
            }
            if (local_56 == (char *)0x0) {
              uVar15 = (undefined2)((ulong)local_36 >> 0x10);
              pcVar9 = (char *)local_36;
              if ((*(long *)(pcVar9 + 0x1d) == 0) || (local_7d == '\0')) {
                if (*(long *)(pcVar9 + 0x43) == 0) {
                  in_EDX = (char *)0x0;
                  pcVar7 = (char *)0x0;
                }
                else {
                  puVar3 = *(undefined2 **)(pcVar9 + 0x43);
                  in_EDX = (char *)(ulong)(uint)((undefined2 *)puVar3)[1];
                  pcVar7 = (char *)*puVar3;
                }
                local_6a._2_2_ = (char *)in_EDX;
                local_6a = (char *)CONCAT22(local_6a._2_2_,pcVar7);
                local_6b = '\x01';
                local_66 = *(long *)(pcVar9 + 0x1d);
                do {
                  pcVar19 = local_6a;
                  lVar14 = local_66 + -1;
                  if (local_66 < 1) goto LAB_1068_36c9;
                  if (*local_6a == -6) break;
                  local_6a = (char *)CONCAT22(local_6a._2_2_,(char *)local_6a + 1);
                  cStack_87 = *pcVar19;
                  if (((cStack_87 == ' ') || (cStack_87 == '\t')) || (cStack_87 == '\r')) {
                    bVar6 = true;
                  }
                  else {
                    bVar6 = false;
                  }
                  local_66 = lVar14;
                } while (!bVar6);
                local_6b = '\0';
LAB_1068_36c9:
                if ((*(long *)(pcVar9 + 0x1d) == 0) || (local_66 = lVar14, local_6b != '\0')) {
                  local_56 = local_5a;
                  local_66 = lVar14;
                }
              }
            }
            if (((long)local_56 < (long)local_5a) && ((long)local_4e < (long)local_5a)) {
              plStack_a = (long *)0x0;
              local_10._2_2_ = (char *)local_56;
              local_c = (char *)((ulong)local_56 >> 0x10);
              puVar3 = *(undefined2 **)((char *)local_74 + 0x43);
              local_10._0_2_ = (char *)((undefined2 *)puVar3)[1];
              pcStack_12 = (char *)*puVar3;
              pcStack_16 = (char *)local_74 + 0x35;
              pcStack_14 = local_74._2_2_;
              uStack_1a._0_2_ = (char *)local_82;
              uStack_1a._2_2_ = (char *)((ulong)local_82 >> 0x10);
              pcStack_1c = (char *)CONCAT11(cStack_83,local_84);
              pcStack_1e = pcStack_86;
              pcStack_20 = (char *)0x1090;
              local_22 = (char *)s_Allocation_before_CleanUpMemoryM_1150_3728 + 2;
              // String constant reference
              FUN_1090_0860();
            }
          }
          pcVar9 = (char *)in_EDX;
          pcVar7 = (char *)local_36;
          uVar15 = (undefined2)((ulong)local_36 >> 0x10);
          if ((long)local_56 < 1) {
            if ((local_7d == '\0') &&
               (*(int *)((int)*(undefined4 *)((char *)local_74 + 0x2d) + 0x10) != 1)) {
              local_c = (char *)*(undefined4 *)(pcVar7 + 0x1d);
              plStack_a = (long *)((ulong)*(undefined4 *)(pcVar7 + 0x1d) >> 0x10);
              puVar3 = *(undefined2 **)(pcVar7 + 0x43);
              local_10._2_2_ = (char *)((undefined2 *)puVar3)[1];
              local_10._0_2_ = (char *)*puVar3;
              pcStack_12 = (char *)0x1090;
              pcStack_14 = (char *)s_The_file_name_you_entered_is_too_1150_3b70 + 0x1f;
              // String constant reference
              pcVar9 = (char *)FUN_1068_232f();
              local_56 = (char *)CONCAT22((char *)in_EDX,pcVar9);
              if (0 < (long)local_56) {
                plStack_a = (long *)local_36._2_2_;
                local_c = (char *)local_36;
                local_10._2_2_ = (char *)0x1090;
                local_10._0_2_ = (char *)s_The_file_name_you_entered_is_too_1150_3b70 + 0x40;
                // String constant reference
                pcVar9 = (char *)FUN_1068_3cdd();
                local_74 = (char *)CONCAT22((char *)in_EDX,pcVar9);
                pcVar18 = (char *)((ulong)local_36 >> 0x10);
                pcVar7 = (char *)local_36;
                pcVar19 = pcVar7 + 0x3e;
                pcVar19[0] = '\0';
                pcVar19[1] = '\0';
                pcVar19[2] = '\0';
                pcVar19[3] = '\0';
                if ((long)local_4e < *(long *)(pcVar7 + 0x1d) + *(long *)(pcVar9 + 0x1d)) {
                  plStack_a = (long *)0x1;
                  local_10._2_2_ = (char *)*(undefined4 *)(pcVar7 + 0x1d);
                  local_c = (char *)((ulong)*(undefined4 *)(pcVar7 + 0x1d) >> 0x10);
                  puVar3 = *(undefined2 **)(pcVar7 + 0x43);
                  local_10._0_2_ = (char *)((undefined2 *)puVar3)[1];
                  pcStack_12 = (char *)*puVar3;
                  pcStack_16 = pcVar7 + 0x35;
                  uStack_1a._0_2_ = (char *)local_4e;
                  uStack_1a._2_2_ = (char *)((ulong)local_4e >> 0x10);
                  pcStack_1c = local_4a._2_2_;
                  pcStack_1e = (char *)local_4a;
                  pcStack_20 = (char *)0x1090;
                  local_22 = (char *)s_Debugger_called_1150_3c0c + 5;
                  // String constant reference
                  pcStack_14 = pcVar18;
                  FUN_1090_0860();
                  plStack_a = (long *)local_36._2_2_;
                  local_c = (char *)local_36;
                  local_10._2_2_ = (char *)0x1090;
                  local_10._0_2_ = (char *)s_Mac_Window_1150_3c1e + 10;
                  // String constant reference
                  FUN_1068_1878();
                }
              }
            }
            uVar15 = (undefined2)((ulong)local_36 >> 0x10);
            local_4e = local_4e + -*(long *)((char *)local_36 + 0x1d);
            while( true ) {
              uVar16 = (undefined2)((ulong)local_4a >> 0x10);
              if ((*(long *)((char *)local_4a + 8) == 0) || (0 < (long)local_4e)) break;
              local_4a = *(char **)((char *)local_4a + 8);
              local_4e = local_4e + *(long *)((char *)local_4a + 0x40);
            }
            local_52 = local_52 + *(long *)((char *)local_36 + 0x1d);
            local_36 = local_74;
            pcVar9 = (char *)0x1090;
          }
          else {
            if (*(long *)(pcVar7 + 0x43) == 0) {
              plStack_a = (long *)0x1090;
              local_c = (char *)0x37bc;
              uVar15 = FUN_10a8_03dd();
              uVar16 = (undefined2)((ulong)local_36 >> 0x10);
              *(char **)((char *)local_36 + 0x45) = pcVar9;
              *(undefined2 *)((char *)local_36 + 0x43) = uVar15;
            }
            else {
              plStack_a = *(long **)(pcVar7 + 0x45);
              local_c = *(char **)(pcVar7 + 0x43);
              local_10._2_2_ = (char *)0x1090;
              local_10._0_2_ = (char *)s_FlushEvents_1150_37a7 + 3;
              // String constant reference
              FUN_10a8_03b1();
            }
            uVar15 = (undefined2)((ulong)local_36 >> 0x10);
            piVar4 = *(int **)((char *)local_36 + 0x43);
            local_c = (char *)(*piVar4 + *(int *)((char *)local_36 + 0x1d));
            plStack_a = (long *)((int *)piVar4)[1];
            puVar3 = *(undefined2 **)((char *)local_74 + 0x43);
            local_10._2_2_ = (char *)((undefined2 *)puVar3)[1];
            local_10._0_2_ = (char *)*puVar3;
            pcStack_12 = (char *)0x10a8;
            pcVar9 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
            // String constant reference
            pcStack_14 = (char *)s_CDERR_GENERALCODES_1150_37ee + 0xd;
            // String constant reference
            FUN_1120_103c();
            plStack_a = (long *)((ulong)local_36 >> 0x10);
            local_c = (char *)local_36;
            if (local_78 < *(long *)(local_c + 0x3e)) {
              *(long *)(local_c + 0x3e) = local_78;
            }
            local_5e = *(char **)((char *)local_74 + 0x2d);
            uVar15 = (undefined2)((ulong)local_5e >> 0x10);
            pcVar7 = (char *)local_5e;
            if ((*(char **)(pcVar7 + 0x12) == local_36) &&
               (*(long *)(local_c + 0x1d) < *(long *)(pcVar7 + 0x16) + *(long *)(pcVar7 + 0x40))) {
              pcVar7[0x58] = '\0';
            }
            if (*(long *)(local_c + 0x1d) == 0) {
              uVar16 = (undefined2)((ulong)*(undefined4 *)(local_c + 0x10) >> 0x10);
              iVar8 = (int)*(undefined4 *)(local_c + 0x10);
              uVar15 = *(undefined2 *)(iVar8 + 0x2d);
              *(undefined2 *)(local_c + 0x2f) = *(undefined2 *)(iVar8 + 0x2f);
              *(undefined2 *)(local_c + 0x2d) = uVar15;
            }
            local_10._2_2_ = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
            // String constant reference
            local_10._0_2_ = (char *)s_CDERR_LOCKRESFAILURE_1150_3889 + 8;
            // String constant reference
            FUN_1068_17b8();
            uVar15 = (undefined2)((ulong)local_36 >> 0x10);
            uVar2 = **(undefined4 **)((char *)local_36 + 0x43);
            *(undefined1 *)((int)uVar2 + *(int *)((char *)local_36 + 0x1d)) = 0;
            plStack_a = (long *)((ulong)local_74 >> 0x10);
            local_c = (char *)local_74;
            local_10._2_2_ = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
            // String constant reference
            local_10._0_2_ = (char *)s_CDERR_MEMLOCKFAILURE_1150_38b4 + 0x11;
            // String constant reference
            FUN_1068_17b8();
            plStack_a = (long *)((ulong)local_36 >> 0x10);
            local_c = (char *)local_36;
            if (*(long *)(local_c + 0x21) < (long)(local_40 + local_42)) {
              local_10._2_2_ = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
              // String constant reference
              local_10._0_2_ = (char *)s_PDERR_PRINTERCODES_1150_38ec + 2;
              // String constant reference
              FUN_1068_1878();
            }
            uVar15 = (undefined2)((ulong)local_74 >> 0x10);
            ((char *)local_74)[0x3d] = '\0';
            local_8c = *(char **)((char *)local_74 + 0x2d);
            pcVar7 = (char *)((ulong)local_8c >> 0x10);
            if (*(char **)((char *)local_8c + 0x12) == local_74) {
              plStack_a = (long *)((ulong)local_36 >> 0x10);
              local_c = (char *)local_36;
              pcStack_12 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
              // String constant reference
              pcVar9 = (char *)0x1030;
              pcStack_14 = (char *)s_PDERR_RETDEFFAILURE_1150_3925 + 0x11;
              // String constant reference
              local_10._0_2_ = (char *)local_8c;
              local_10._2_2_ = pcVar7;
              FUN_1030_081d();
            }
            local_8c = *(char **)((char *)local_8c + 8);
            while( true ) {
              local_c = (char *)local_36;
              plStack_a = (long *)((ulong)local_36 >> 0x10);
              if (local_8c == (char *)0x0) break;
              pcVar18 = (char *)((ulong)local_8c >> 0x10);
              pcVar7 = (char *)local_8c;
              if (*(char **)(pcVar7 + 0x12) != local_74) break;
              if ((long)local_56 <= *(long *)(pcVar7 + 0x16)) {
                plStack_a = (long *)local_74._2_2_;
                local_c = (char *)local_74;
              }
              pcStack_14 = (char *)s_PDERR_DNDMMISMATCH_1150_3998 + 1;
              // String constant reference
              pcStack_12 = pcVar9;
              local_10._0_2_ = pcVar7;
              local_10._2_2_ = pcVar18;
              FUN_1030_081d();
              local_8c = *(char **)((char *)local_8c + 8);
              pcVar9 = (char *)0x1030;
            }
            local_4e = local_4e + -*(long *)(local_c + 0x1d);
            while( true ) {
              uVar15 = (undefined2)((ulong)local_4a >> 0x10);
              pcVar7 = (char *)local_4a;
              if ((*(long *)(pcVar7 + 8) == 0) || (0 < (long)local_4e)) break;
              local_4a = *(char **)(pcVar7 + 8);
              local_4e = local_4e + *(long *)((char *)local_4a + 0x40);
            }
            *(char **)((char *)local_74 + 0x2d) = local_4a;
            if (*(long *)((char *)local_74 + 0x1d) < 1) {
              uVar15 = (undefined2)((ulong)*(undefined4 *)((char *)local_74 + 0x2d) >> 0x10);
              iVar8 = (int)*(undefined4 *)((char *)local_74 + 0x2d);
              pcVar7 = (char *)*(undefined2 *)(iVar8 + 0x12);
              in_EDX = (char *)ZEXT24(pcVar7);
              pcVar18 = pcVar9;
              if (((char *)*(int *)(iVar8 + 0x14) == local_74._2_2_) && (pcVar7 == (char *)local_74)
                 ) {
                local_c = (char *)s_CCERR_CHOOSECOLORCODES_1150_3aaa + 0xd;
                // String constant reference
                plStack_a = (long *)pcVar9;
                local_c = (char *)FUN_1068_0bf7();
                plStack_a = (long *)in_EDX;
                local_90 = (char *)CONCAT22(plStack_a,local_c);
                if (local_90 == (char *)0x0) {
                  plStack_a = (long *)((ulong)local_36 >> 0x10);
                  local_c = (char *)local_36;
                }
                uVar15 = (undefined2)((ulong)local_74 >> 0x10);
                local_10._2_2_ = *(char **)((char *)local_74 + 0x2f);
                local_10._0_2_ = *(char **)((char *)local_74 + 0x2d);
                pcVar18 = (char *)0x1030;
                pcStack_14 = (char *)s_The_file_name_you_selected_is_to_1150_3ae3 + 0x12;
                // String constant reference
                pcStack_12 = pcVar9;
                FUN_1030_081d();
              }
              local_c = (char *)s_The_file_name_you_selected_is_to_1150_3ae3 + 0x1f;
              // String constant reference
              plStack_a = (long *)pcVar18;
              FUN_1068_123d();
              local_10._0_2_ = (char *)local_74;
              local_10._2_2_ = (char *)((ulong)local_74 >> 0x10);
              pcVar9 = pcVar18;
              if (local_74 != (char *)0x0) {
                plStack_a = (long *)(char *)local_10;
                pcVar9 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
                // String constant reference
                local_10._2_2_ = (char *)s_The_file_name_you_selected_is_to_1150_3ae3 + 0x3e;
                // String constant reference
                local_c = pcVar18;
                uVar10 = FUN_1138_030b();
                *(long *)0x10 = *(long *)0x10 + (ulong)uVar10;
                local_22 = (char *)0x2e;
                plStack_a = (long *)(char *)local_10;
                puVar3 = (undefined2 *)*(undefined2 **)CONCAT22(local_10._2_2_,(char *)local_10);
                local_c = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
                // String constant reference
                local_10._2_2_ = (char *)s_The_file_name_you_selected_is_to_1150_3ae3 + 0x61;
                // String constant reference
                (*(code *)*puVar3)();
                local_22 = (char *)0x26;
              }
            }
            else {
              local_90 = (char *)**(undefined4 **)((char *)local_74 + 0x43);
              local_96._2_2_ = (char *)local_90 + (int)(char *)local_56;
              in_EDX = (char *)ZEXT24(local_96._2_2_);
              local_92 = (undefined1)((ulong)local_90 >> 0x10);
              cStack_91 = (char)((ulong)local_90 >> 0x18);
              local_66 = *(long *)((char *)local_74 + 0x1d);
              while( true ) {
                lVar14 = local_66 + -1;
                if (local_66 < 1) break;
                *local_90 = *(char *)CONCAT13(cStack_91,CONCAT12(local_92,local_96._2_2_));
                local_96._2_2_ = local_96._2_2_ + 1;
                local_90 = (char *)CONCAT22(local_90._2_2_,(char *)local_90 + 1);
                local_66 = lVar14;
              }
              local_52 = local_52 + *(long *)(local_c + 0x1d);
              local_36 = local_74;
              local_66 = lVar14;
              if (*(char **)(pcVar7 + 0x12) != local_74) {
                pcVar7[0x58] = '\0';
              }
            }
          }
        }
      }
      else {
        local_82 = local_74;
        if (pcVar18[0x42] != '\0') {
          pcVar7[0x42] = '\x01';
        }
        local_5e = *(char **)(pcVar18 + 0x2d);
        uVar15 = (undefined2)((ulong)local_5e >> 0x10);
        pcVar7 = (char *)local_5e;
        if ((*(char **)(pcVar7 + 0x12) != local_74) && (*(long *)(pcVar7 + 8) != 0)) {
          local_5e = *(char **)(pcVar7 + 8);
        }
        pcVar7 = pcVar9;
        if (*(char **)((char *)local_5e + 0x12) == local_74) {
          plStack_a = (long *)0x1090;
          local_c = (char *)s_Click_OK_to_return_to_Windows__1150_342d + 10;
          // String constant reference
          pcStack_86 = (char *)FUN_1068_0bf7();
          plStack_a = (long *)in_EDX;
          local_84 = SUB41(in_EDX,0);
          cStack_83 = (char)((ulong)in_EDX >> 8);
          local_c = pcStack_86;
          if (CONCAT13(cStack_83,CONCAT12(local_84,pcStack_86)) == 0) {
            plStack_a = (long *)((ulong)local_36 >> 0x10);
            local_c = (char *)local_36;
          }
          local_10._2_2_ = local_5e._2_2_;
          local_10._0_2_ = (char *)local_5e;
          pcStack_12 = (char *)0x1090;
          pcVar7 = (char *)0x1030;
          pcStack_14 = (char *)s_system_resources_have_been_used_u_1150_3460 + 0x10;
          // String constant reference
          FUN_1030_081d();
        }
        local_c = (char *)s_system_resources_have_been_used_u_1150_3460 + 0x1d;
        // String constant reference
        plStack_a = (long *)pcVar7;
        FUN_1068_123d();
        local_c = (char *)local_82;
        pcVar9 = pcVar7;
        if (local_82 != (char *)0x0) {
          plStack_a = (long *)local_c;
          pcVar9 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
          // String constant reference
          local_10._2_2_ = (char *)s_can_only_run_with_a_256_color_di_1150_3484 + 0x18;
          // String constant reference
          local_c = pcVar7;
          uVar10 = FUN_1138_030b();
          *(long *)0x10 = *(long *)0x10 + (ulong)uVar10;
          local_22 = (char *)0x1e;
          plStack_a = (long *)local_c;
          puVar3 = (undefined2 *)*(undefined2 **)CONCAT22(local_c,local_c);
          local_c = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
          // String constant reference
          local_10._2_2_ = (char *)s_can_only_run_with_a_256_color_si_1150_34b3 + 0xc;
          // String constant reference
          (*(code *)*puVar3)();
          local_22 = (char *)0x16;
        }
        uVar15 = (undefined2)((ulong)local_36 >> 0x10);
        pcVar7 = (char *)local_36;
        if (*(long *)(pcVar7 + 0x10) == 0) {
          local_c = (char *)s_can_only_run_with_a_256_color_si_1150_34b3 + 0x38;
          // String constant reference
          plStack_a = (long *)pcVar9;
          iVar8 = FUN_1068_0c92();
        }
        else {
          in_EDX = (char *)(ulong)*(uint *)(pcVar7 + 0x12);
          iVar8 = *(int *)(pcVar7 + 0x10);
        }
        if (iVar8 == 0 && (char *)in_EDX == (char *)0x0) {
          local_36 = (char *)0x0;
        }
      }
    }
    else {
      local_82 = *(char **)(pcVar7 + 0x1d);
      cStack_83 = (long)local_82 <= (long)local_4e;
      while( true ) {
        plStack_a = (long *)((ulong)local_4a >> 0x10);
        local_c = (char *)local_4a;
        if ((*(long *)(local_c + 8) == 0) || ((long)local_82 <= (long)local_4e)) break;
        local_82 = local_82 + -(long)local_4e;
        local_4a = *(char **)(local_c + 8);
        local_4e = *(char **)((char *)local_4a + 0x40);
      }
      local_4e = local_4e + -(long)local_82;
      if (param_5 == 0) {
        if (*(int *)(local_c + 0x10) == 1) {
          local_9a = local_4a;
          local_10._2_2_ = (char *)0x1090;
          pcVar18 = (char *)0x1030;
          local_10._0_2_ = (char *)s_ImageToRegion_called_on_Windows_f_1150_2ce5 + 0x18;
          // String constant reference
          pcVar7 = (char *)FUN_1030_0be4();
          pcVar9 = (char *)in_EDX;
          local_4a = (char *)CONCAT22(pcVar9,pcVar7);
          while( true ) {
            if ((local_9a == (char *)0x0) || (*(int *)((char *)local_9a + 0x10) != 1)) break;
            local_9a = *(char **)((char *)local_9a + 0xc);
          }
          if (local_9a == (char *)0x0) {
            (pcVar7 + 0x1a)[0] = '\0';
            (pcVar7 + 0x1a)[1] = '\0';
            (pcVar7 + 0x1c)[0] = '\0';
            (pcVar7 + 0x1c)[1] = '\0';
            (pcVar7 + 0x1e)[0] = '\0';
            (pcVar7 + 0x1e)[1] = '\0';
            (pcVar7 + 0x20)[0] = -1;
            (pcVar7 + 0x20)[1] = -1;
            (pcVar7 + 0x22)[0] = -1;
            (pcVar7 + 0x22)[1] = -1;
            (pcVar7 + 0x24)[0] = -1;
            (pcVar7 + 0x24)[1] = -1;
            (pcVar7 + 0x26)[0] = '\0';
            (pcVar7 + 0x26)[1] = '\0';
            (pcVar7 + 0x28)[0] = '\t';
            (pcVar7 + 0x28)[1] = '\0';
            (pcVar7 + 0x2a)[0] = '\0';
            (pcVar7 + 0x2a)[1] = '\0';
            (pcVar7 + 0x2c)[0] = '\0';
            (pcVar7 + 0x2c)[1] = '\0';
            (pcVar7 + 0x2e)[0] = '\0';
            (pcVar7 + 0x2e)[1] = '\0';
            (pcVar7 + 0x30)[0] = '\0';
            (pcVar7 + 0x30)[1] = '\0';
            (pcVar7 + 0x36)[0] = -1;
            (pcVar7 + 0x36)[1] = -1;
            (pcVar7 + 0x3a)[0] = '\x01';
            (pcVar7 + 0x3a)[1] = '\0';
            (pcVar7 + 0x34)[0] = -1;
            (pcVar7 + 0x34)[1] = -1;
            (pcVar7 + 0x38)[0] = '\x01';
            (pcVar7 + 0x38)[1] = '\0';
            (pcVar7 + 0x32)[0] = '\0';
            (pcVar7 + 0x32)[1] = '\0';
          }
          else {
            local_c = (char *)local_9a + 0x1a;
            plStack_a = (long *)local_9a._2_2_;
            local_10._2_2_ = (char *)0x1030;
            pcVar18 = (char *)0x1000;
            local_10._0_2_ = (char *)s_sprite_data_inconsistent_1150_2d3d + 0x12;
            // String constant reference
            FUN_1000_480f();
          }
          local_c = (char *)s_MakeSpriteRec_returning_nil_1150_2de9 + 0xc;
          // String constant reference
          plStack_a = (long *)pcVar18;
          uVar15 = FUN_1068_0bf7();
          local_9e = CONCAT22((char *)in_EDX,uVar15);
          pcVar9 = pcVar18;
          if (local_9e != 0) {
            plStack_a = (long *)((ulong)local_36 >> 0x10);
            local_c = (char *)local_36;
            local_10._2_2_ = local_4a._2_2_;
            local_10._0_2_ = (char *)local_4a;
            pcVar9 = (char *)0x1030;
            pcStack_14 = (char *)s_GetSpriteItemPtr_1150_2e1d + 4;
            // String constant reference
            pcStack_12 = pcVar18;
            FUN_1030_081d();
            if (*(long *)((char *)local_4a + 8) != 0) {
              while (local_9e != 0) {
                uVar15 = (undefined2)((ulong)local_9e >> 0x10);
                if ((char *)*(undefined4 *)((int)local_9e + 0x2d) != local_4a) break;
                *(undefined4 *)((int)local_9e + 0x2d) = *(undefined4 *)((char *)local_4a + 8);
                plStack_a = (long *)0x1030;
                local_c = (char *)s_LoadSpritePtr_failed_1150_2e4d + 1;
                // String constant reference
                uVar15 = FUN_1068_0bf7();
                local_9e = CONCAT22((char *)in_EDX,uVar15);
              }
            }
          }
        }
        local_88 = SUB41(local_4a,0);
        cStack_87 = (char)((ulong)local_4a >> 8);
        pcStack_86 = (char *)((ulong)local_4a >> 0x10);
        local_8c = param_3;
      }
      else {
        local_88 = (undefined1)param_5;
        cStack_87 = (char)((ulong)param_5 >> 8);
        local_90 = local_4a;
        *(undefined4 *)((int)param_5 + 0xc) = local_4a;
        local_8c = (char *)*(undefined4 *)((int)param_5 + 0x40);
        pcStack_86 = param_5._2_2_;
      }
      local_10._2_2_ = (char *)param_3;
      pcVar7 = local_10._2_2_;
      local_c = (char *)((ulong)param_3 >> 0x10);
      pcVar18 = local_c;
      uStack_1a._0_2_ = (char *)local_8c;
      uStack_1a._2_2_ = (char *)((ulong)local_8c >> 0x10);
      pcStack_20 = pcVar9;
      if (local_3e < 1) {
        local_56 = param_3;
        local_5a = param_3;
        plStack_a = (long *)0x0;
        local_10._0_2_ = param_2._2_2_;
        pcStack_12 = (char *)param_2;
        pcStack_16 = (char *)0x0;
        pcStack_14 = (char *)0x0;
        pcStack_1c = pcStack_86;
        pcStack_1e = (char *)CONCAT11(cStack_87,local_88);
        local_22 = (char *)s_SpriteDoCmd__non_text_sprite_1150_3004 + 10;
        // String constant reference
        FUN_1090_0860();
      }
      else {
        plStack_a = (long *)(char *)local_7c;
        local_10._0_2_ = param_2._2_2_;
        pcStack_12 = (char *)param_2;
        pcStack_16 = (char *)0x0;
        pcStack_14 = (char *)0x0;
        pcStack_1c = pcStack_86;
        pcStack_1e = (char *)CONCAT11(cStack_87,local_88);
        local_22 = (char *)s_No_sprite_1150_2ee0;
        // String constant reference
        pcVar9 = (char *)FUN_1090_0d5d();
        local_5a = (char *)CONCAT22((char *)in_EDX,pcVar9);
        pcVar19 = local_5a;
        if (local_5a != param_3) {
          local_10._2_2_ = param_2._2_2_;
          local_10._0_2_ = (char *)param_2;
          pcStack_12 = (char *)0x1090;
          pcStack_14 = (char *)s_ShowSpriteAtSpot_2_1150_2f05 + 10;
          // String constant reference
          local_c = pcVar7;
          plStack_a = (long *)pcVar18;
          pcVar9 = (char *)FUN_1068_232f();
          pcVar19 = (char *)CONCAT22((char *)in_EDX,pcVar9);
        }
        local_56 = pcVar19;
        if (local_56 == (char *)0x0) {
          uVar15 = (undefined2)((ulong)local_36 >> 0x10);
          pcVar9 = (char *)local_36;
          if ((*(long *)(pcVar9 + 0x1d) == 0) || (local_7d == '\0')) {
            if (*(long *)(pcVar9 + 0x43) == 0) {
              in_EDX = (char *)0x0;
              pcVar7 = (char *)0x0;
            }
            else {
              puVar3 = *(undefined2 **)(pcVar9 + 0x43);
              in_EDX = (char *)(ulong)(uint)((undefined2 *)puVar3)[1];
              pcVar7 = (char *)*puVar3;
            }
            local_6a._2_2_ = (char *)in_EDX;
            local_6a = (char *)CONCAT22(local_6a._2_2_,pcVar7);
            local_6b = '\x01';
            local_66 = *(long *)(pcVar9 + 0x1d);
            do {
              pcVar19 = local_6a;
              lVar14 = local_66 + -1;
              if (local_66 < 1) goto LAB_1068_2fc1;
              if (*local_6a == -6) break;
              local_6a = (char *)CONCAT22(local_6a._2_2_,(char *)local_6a + 1);
              cStack_91 = *pcVar19;
              if (((cStack_91 == ' ') || (cStack_91 == '\t')) || (cStack_91 == '\r')) {
                bVar6 = true;
              }
              else {
                bVar6 = false;
              }
              local_66 = lVar14;
            } while (!bVar6);
            local_6b = '\0';
LAB_1068_2fc1:
            if ((*(long *)(pcVar9 + 0x1d) == 0) || (local_66 = lVar14, local_6b != '\0')) {
              local_56 = local_5a;
              local_66 = lVar14;
            }
          }
        }
      }
      pcVar9 = (char *)local_36;
      uVar15 = (undefined2)((ulong)local_36 >> 0x10);
      if ((long)local_56 < 1) {
        pcVar19 = (char *)CONCAT22(uStack_1a._2_2_,(char *)uStack_1a);
        if (local_7d == '\0') {
          local_c = (char *)*(undefined4 *)(pcVar9 + 0x1d);
          plStack_a = (long *)((ulong)*(undefined4 *)(pcVar9 + 0x1d) >> 0x10);
          puVar3 = *(undefined2 **)(pcVar9 + 0x43);
          local_10._2_2_ = (char *)((undefined2 *)puVar3)[1];
          local_10._0_2_ = (char *)*puVar3;
          pcStack_12 = (char *)0x1090;
          pcStack_14 = (char *)s_Refresh_gDressed___Causes_Refres_1150_327b + 0x13;
          // String constant reference
          pcVar9 = (char *)FUN_1068_232f();
          pcVar7 = (char *)in_EDX;
          local_56 = (char *)CONCAT22(pcVar7,pcVar9);
          pcVar19 = (char *)CONCAT22(uStack_1a._2_2_,(char *)uStack_1a);
          if (0 < (long)local_56) {
            plStack_a = (long *)local_36._2_2_;
            local_c = (char *)local_36;
            local_10._2_2_ = (char *)0x1090;
            local_10._0_2_ = (char *)s_Copy_gFinal_To_Window_1150_32a6 + 9;
            // String constant reference
            pcVar9 = (char *)FUN_1068_3cdd();
            pcVar19 = (char *)CONCAT22(uStack_1a._2_2_,(char *)uStack_1a);
            local_74 = (char *)CONCAT22(pcVar7,pcVar9);
            uStack_1a._2_2_ = (char *)((ulong)local_36 >> 0x10);
            uStack_1a._0_2_ = (char *)local_36;
            pcVar1 = (char *)uStack_1a + 0x3e;
            pcVar1[0] = '\0';
            pcVar1[1] = '\0';
            pcVar1[2] = '\0';
            pcVar1[3] = '\0';
            in_EDX = (char *)(*(long *)((char *)local_4a + 0x40) - (long)local_4e);
            if ((long)in_EDX < *(long *)((char *)uStack_1a + 0x1d) + *(long *)(pcVar9 + 0x1d)) {
            // Register variable - x86 register passed by caller
              plStack_a = (long *)0x1;
              local_10._2_2_ = (char *)*(undefined4 *)((char *)uStack_1a + 0x1d);
              local_c = (char *)((ulong)*(undefined4 *)((char *)uStack_1a + 0x1d) >> 0x10);
              puVar3 = *(undefined2 **)((char *)uStack_1a + 0x43);
              local_10._0_2_ = (char *)((undefined2 *)puVar3)[1];
              pcStack_12 = (char *)*puVar3;
              pcStack_16 = (char *)uStack_1a + 0x35;
              pcStack_1c = (char *)0x1090;
              pcStack_1e = (char *)s_blt_db_window_class_1150_330a + 0xe;
              // String constant reference
              pcStack_14 = uStack_1a._2_2_;
              uStack_1a._0_2_ = (char *)FUN_1068_138a();
              uStack_1a._2_2_ = (char *)in_EDX;
              uVar15 = (undefined2)((ulong)local_36 >> 0x10);
              pcStack_1c = *(char **)((char *)local_36 + 0x2f);
              pcStack_1e = *(char **)((char *)local_36 + 0x2d);
              pcStack_20 = (char *)0x1090;
              local_22 = (char *)s_Dialog_timer_not_set_1150_3330 + 6;
              // String constant reference
              uVar10 = FUN_1030_0ed2();
              in_EDX = (char *)(CONCAT22(uStack_1a._2_2_,(char *)uStack_1a) -
                               ((ulong)uVar10 | (long)in_EDX << 0x10));
                               // Register variable - x86 register passed by caller
              uVar15 = (undefined2)((ulong)local_36 >> 0x10);
              pcVar9 = (char *)local_36;
              uStack_1a = (char *)(*(long *)((int)*(undefined4 *)(pcVar9 + 0x2d) + 0x40) -
                                  (long)in_EDX);
                                  // Register variable - x86 register passed by caller
              pcStack_1c = *(char **)(pcVar9 + 0x2f);
              pcStack_1e = *(char **)(pcVar9 + 0x2d);
              pcStack_20 = (char *)0x1030;
              local_22 = (char *)s_Unable_to_allocate_memory__sDlog_1150_3358 + 0x10;
              // String constant reference
              FUN_1090_0860();
              plStack_a = (long *)local_36._2_2_;
              local_c = (char *)local_36;
              local_10._2_2_ = (char *)0x1090;
              local_10._0_2_ = (char *)s_Unable_to_allocate_memory__sDlog_1150_3358 + 0x27;
              // String constant reference
              FUN_1068_1878();
              pcVar19 = uStack_1a;
            }
          }
        }
        pcVar9 = (char *)0x1090;
        uStack_1a = pcVar19;
        if (local_7d != '\0') {
          plStack_a = (long *)0x1090;
          local_c = (char *)s_BUTTON_1150_338d + 5;
          // String constant reference
          pcVar7 = (char *)FUN_1068_0ea7();
          local_74 = (char *)CONCAT22((char *)in_EDX,pcVar7);
          *(char **)(pcVar7 + 0x2d) = local_4a;
        }
        local_52 = local_52 + *(long *)((char *)local_36 + 0x1d);
        local_36 = local_74;
      }
      else {
        if (*(long *)(pcVar9 + 0x43) == 0) {
          plStack_a = (long *)0x1090;
          local_c = (char *)s_GetSpriteText__non_text_sprite_1150_3042 + 0x15;
          // String constant reference
          uVar15 = FUN_10a8_03dd();
          uVar16 = (undefined2)((ulong)local_36 >> 0x10);
          *(char **)((char *)local_36 + 0x45) = (char *)in_EDX;
          *(undefined2 *)((char *)local_36 + 0x43) = uVar15;
        }
        else {
          plStack_a = *(long **)(pcVar9 + 0x45);
          local_c = *(char **)(pcVar9 + 0x43);
          local_10._2_2_ = (char *)0x1090;
          local_10._0_2_ = (char *)s_GetSpriteText__non_text_sprite_1150_3042 + 3;
          // String constant reference
          FUN_10a8_03b1();
        }
        uVar15 = (undefined2)((ulong)local_36 >> 0x10);
        piVar4 = *(int **)((char *)local_36 + 0x43);
        local_c = (char *)(*piVar4 + *(int *)((char *)local_36 + 0x1d));
        plStack_a = (long *)((int *)piVar4)[1];
        local_10._2_2_ = param_2._2_2_;
        local_10._0_2_ = (char *)param_2;
        pcStack_12 = (char *)0x10a8;
        pcVar9 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
        // String constant reference
        pcStack_14 = (char *)s_ReplaceSpriteText__non_text_spri_1150_3080 + 0xe;
        // String constant reference
        FUN_1120_103c();
        plStack_a = (long *)((ulong)local_36 >> 0x10);
        local_c = (char *)local_36;
        if (local_78 < *(long *)(local_c + 0x3e)) {
          *(long *)(local_c + 0x3e) = local_78;
        }
        local_10._2_2_ = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
        // String constant reference
        local_10._0_2_ = (char *)s_ReplaceSpriteText__non_text_spri_1150_30a3 + 0x20;
        // String constant reference
        FUN_1068_17b8();
        uVar15 = (undefined2)((ulong)local_36 >> 0x10);
        uVar2 = **(undefined4 **)((char *)local_36 + 0x43);
        *(undefined1 *)((int)uVar2 + *(int *)((char *)local_36 + 0x1d)) = 0;
        if (((long)local_56 < (long)local_5a) && ((long)local_8c < (long)local_56)) {
          plStack_a = (long *)0x0;
          local_10._2_2_ = (char *)local_56;
          local_c = (char *)((ulong)local_56 >> 0x10);
          local_10._0_2_ = param_2._2_2_;
          pcStack_12 = (char *)param_2;
          pcStack_16 = (char *)0x0;
          pcStack_14 = (char *)0x0;
          uStack_1a._0_2_ = (char *)local_8c;
          uStack_1a._2_2_ = (char *)((ulong)local_8c >> 0x10);
          pcStack_1c = pcStack_86;
          pcStack_1e = (char *)CONCAT11(cStack_87,local_88);
          pcStack_20 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
          // String constant reference
          pcVar9 = (char *)0x1090;
          local_22 = (char *)s_ConvertSpriteTextRange__non_text_1150_310c + 0xe;
          // String constant reference
          FUN_1090_0860();
        }
        plStack_a = (long *)((ulong)local_36 >> 0x10);
        local_c = (char *)local_36;
        if (*(long *)(local_c + 0x21) < (long)(local_40 + local_42)) {
          local_10._0_2_ = (char *)s_SetSpriteSize__non_text_sprite_1150_3134 + 0xf;
          // String constant reference
          local_10._2_2_ = pcVar9;
          FUN_1068_1878();
        }
        if (cStack_83 != '\0') {
          ((char *)local_36)[0x3d] = '\0';
        }
        param_2 = (char *)CONCAT22(param_2._2_2_,(char *)param_2 + (int)(char *)local_56);
        param_3 = param_3 + -(long)local_56;
        if (param_5 == 0) {
          local_96 = local_56 + *(long *)(CONCAT11(cStack_87,local_88) + 0x40);
          *(undefined4 *)(CONCAT11(cStack_87,local_88) + 0x40) = local_96;
          local_4e = local_4e + (long)local_56;
          if ((char *)*(undefined4 *)(CONCAT11(cStack_87,local_88) + 0x12) == local_36) {
            *(undefined1 *)(CONCAT11(cStack_87,local_88) + 0x58) = 0;
          }
        }
        else {
          pcStack_12 = (char *)((ulong)local_4a >> 0x10);
          pcStack_14 = (char *)local_4a;
          local_9a = (char *)(*(long *)(pcStack_14 + 0x40) - (long)local_4e);
          plStack_a = (long *)param_5._2_2_;
          uStack_1a._2_2_ = (char *)s_Too_many_backgrounds__Increase_k_1150_31c4 + 0x13;
          // String constant reference
          pcStack_16 = pcVar9;
          local_c = (char *)(int)param_5;
          local_10 = local_9a;
          uVar15 = FUN_1030_1378();
          param_5 = CONCAT22((char *)in_EDX,uVar15);
          local_4e = (char *)(*(long *)((char *)local_4a + 0x40) - (long)local_9a);
          pcVar9 = (char *)0x1030;
        }
        if (param_3 == (char *)0x0) {
          param_2 = (char *)0x0;
        }
        else {
          local_4e = local_4e + -(long)local_56;
          local_c = (char *)0x3214;
          plStack_a = (long *)pcVar9;
          pcVar7 = (char *)FUN_1068_0ea7();
          local_36 = (char *)CONCAT22((char *)in_EDX,pcVar7);
          while( true ) {
            uVar15 = (undefined2)((ulong)local_4a >> 0x10);
            if ((*(long *)((char *)local_4a + 8) == 0) || (-1 < (long)local_4e)) break;
            local_4a = *(char **)((char *)local_4a + 8);
            local_4e = local_4e + *(long *)((char *)local_4a + 0x40);
          }
          *(char **)(pcVar7 + 0x2d) = local_4a;
          local_52 = param_4;
        }
      }
    }
  } while( true );
}



