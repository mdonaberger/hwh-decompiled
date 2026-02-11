//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:22e7_FUN_1020_22e7.c
// Function: 1020:22e7_FUN_1020_22e7
// Address: 1020:22e7
// Segment: 1020 - Code segment - Additional application functions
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

/* Function: FUN_1020_22e7 at 1020:22e7 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1020_22e7(char param_1,long param_2,int *param_3,char param_4,long *****param_5)

{
  char cVar1;
  long *plVar2;
  int iVar3;
  undefined2 uVar4;
  char *pcVar5;
  char *pcVar6;
  int unaff_SS;
  // Register variable - x86 register passed by caller
  long ***local_26 [4];
  long ****local_1e;
  long ***local_1a;
  char *pcStack_18;
  char *pcStack_16;
  char *pcStack_14;
  undefined2 *****local_12;
  long *****local_a;
  
  pcVar5 = (char *)0x1000;
  FUN_1000_41cb();
  if (param_1 != '\0') {
    pcVar5 = (char *)0x10a0;
    local_a = (long *****)((char *)s_qwaveBlockDone__hdr____lx__buf___1150_22fb + 10);
    // String constant reference
    FUN_10a0_0378();
  }
  if (param_2 == 0) {
    local_a = (long *****)&local_12;
    pcVar6 = (char *)0x1000;
    _local_12 = (undefined2 ******)
                CONCAT22(pcVar5,(char *)s_qwaveBlockDone__error__s__d_1150_2376 + 0x19);
                // String constant reference
    FUN_1000_480f();
  }
  else {
    local_a = (long *****)&local_12;
    _local_12 = (undefined2 ******)
                CONCAT22(pcVar5,(char *)s_qwaveBlockDone__hdr____lx__buf___1150_22fb + 0x20);
                // String constant reference
    FUN_1020_01b0();
    local_a = (long *****)&local_12;
    local_12 = (undefined2 *****)((int)param_2 + 0xc);
    pcVar6 = (char *)s_No_room_for_animation_record_1150_10ec + 0x14;
    // String constant reference
    pcStack_16 = (char *)s_qwaveBlockDone__hdr____lx__buf___1150_22fb + 0x3c;
    // String constant reference
    pcStack_14 = pcVar5;
    FUN_1100_0073();
    *(undefined2 *)((int)param_2 + 0x1a) = 0xfd80;
    *(undefined2 *)((int)param_2 + 0x18) = 0xfe20;
    if (param_3 != (int *)0x0) {
      *param_3 = (int)local_12;
      ((int *)param_3)[1] = param_2._2_2_;
      ((int *)param_3)[2] = (int)&local_12;
      ((int *)param_3)[3] = unaff_SS;
    }
  }
  local_a = (long *****)*(undefined2 *)0x6316;
  pcVar5 = (char *)0x1090;
  _local_12 = (undefined2 ******)
              CONCAT22(pcVar6,(char *)s_qwDONE_SKIPPED____h____x__hdr_____1150_239e + 3);
              // String constant reference
  FUN_1090_0000();
  if (param_4 != '\0') {
    local_a = (long *****)&local_12;
    _local_12 = (undefined2 ******)CONCAT22(*(undefined2 *)0x6318,(char *)*(undefined2 *)0x6316);
    pcStack_14 = (char *)*(undefined2 *)0x6314;
    pcStack_16 = (char *)*(undefined2 *)0x6312;
    pcStack_18 = (char *)0x1090;
    local_1a = (long ***)((char *)s_qwDONE_SKIPPED____h____x__hdr_____1150_239e + 0x2b);
    // String constant reference
    FUN_1098_1eca();
    pcVar5 = (char *)0x10e0;
    local_a = (long *****)((char *)s_qwDONE_SKIPPED____h____x__hdr_____1150_239e + 0x33);
    // String constant reference
    FUN_10e0_0cc1();
  }
  if (*(long *)0x5648 == 0) goto LAB_1020_248b;
  pcVar6 = pcVar5;
  if (param_5 == (long *****)0x0) {
LAB_1020_2413:
    _local_1e = (long *****)*(long *)0x5648;
  }
  else {
    local_a = (long *****)param_5;
    cVar1 = FUN_1020_2271();
    if (cVar1 == '\0') goto LAB_1020_2413;
    local_a = (long *****)&local_12;
    _local_12 = (undefined2 ******)CONCAT22(pcVar5,(char *)s_engine_soundsw_c_1150_2401 + 1);
    // String constant reference
    cVar1 = FUN_1020_22aa();
    if (cVar1 == '\0') goto LAB_1020_2413;
    _local_1e = param_5;
  }
  do {
    local_a = (long *****)local_26;
    _local_12 = (undefined2 ******)
                CONCAT22(pcVar6,(char *)s_qwDONE__hdr____lx__buf____d__cou_1150_2412 + 0x18);
                // String constant reference
    FUN_1020_01b0();
    local_a = (long *****)local_26;
    _local_12 = (undefined2 ******)CONCAT22(unaff_SS,&local_12);
    pcVar5 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
    // String constant reference
    pcStack_16 = (char *)s_qwDONE__hdr____lx__buf____d__cou_1150_2412 + 0x2f;
    // String constant reference
    pcStack_14 = pcVar6;
    cVar1 = FUN_1118_0de0();
    if (cVar1 != '\0') {
      local_a = (long *****)local_26;
      uVar4 = (undefined2)((ulong)_local_1e >> 0x10);
      plVar2 = (long *)_local_1e;
      _local_12 = (undefined2 ******)plVar2[6];
      pcStack_14 = (char *)*(undefined2 *)((int)plVar2 + 0x16);
      pcStack_16 = *(char **)(plVar2 + 5);
      pcStack_18 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
      // String constant reference
      local_1a = (long ***)((char *)s_waveOutUnprepareHeader__line_____1150_2447 + 0x26);
      // String constant reference
      FUN_10f0_1651();
      pcVar5 = (char *)0x10e0;
      local_a = (long *****)((char *)s_waveOutUnprepareHeader__line_____1150_2447 + 0x2e);
      // String constant reference
      FUN_10e0_0cc1();
    }
    _local_1e = *(long ******)_local_1e;
    pcVar6 = pcVar5;
  } while (_local_1e != (long *****)*(long *)0x5648);
LAB_1020_248b:
  local_a = (long *****)&local_12;
  _local_12 = (undefined2 ******)CONCAT22(pcVar5,(char *)s_qwaveMMClose___s_1150_2499 + 4);
  // String constant reference
  FUN_1080_0fff();
  local_a = (long *****)&local_a;
  FUN_1090_003a();
  local_a = (long *****)((char *)s_qwaveMMClose__d_1150_24aa + 8);
  // String constant reference
  FUN_10e0_0cc1();
  local_a = (long *****)&local_12;
  FUN_10a0_01c9();
  local_a = (long *****)*(undefined2 *)0x62d2;
  _local_12 = (undefined2 ******)0x10a024d1;
  FUN_1090_0000();
  iVar3 = *(int *)0x631e;
  local_1e = (long ****)0x6320;
  pcVar5 = (char *)0x1090;
  while (iVar3 = iVar3 + -1, -1 < iVar3) {
    local_a = (long *****)&local_1a;
    _local_12 = (undefined2 ******)CONCAT22(unaff_SS,local_1e);
    pcVar6 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
    // String constant reference
    pcStack_16 = (char *)s_zz_sps____d__stereo____d__size___1150_24dd + 0x1c;
    // String constant reference
    pcStack_14 = pcVar5;
    cVar1 = FUN_1118_0de0();
    if (cVar1 != '\0') {
      local_a = (long *****)local_1e;
      FUN_10a0_0000();
      local_a = (long *****)local_1e;
      pcVar6 = (char *)0x1098;
      _local_12 = (undefined2 ******)0x10a02521;
      FUN_1098_1060();
    }
    local_1e = local_1e + 4;
    pcVar5 = pcVar6;
  }
  local_a = (long *****)&local_a;
  FUN_1090_003a();
  return;
}



