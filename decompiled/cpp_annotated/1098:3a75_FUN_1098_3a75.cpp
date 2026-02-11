//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:3a75_FUN_1098_3a75.c
// Function: 1098:3a75_FUN_1098_3a75
// Address: 1098:3a75
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_3a75 at 1098:3a75 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_3a75(char *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,int *param_5,
             char *param_6,int param_7,char *param_8,char param_9,int *param_10,ulong *param_11)

{
  bool bVar1;
  char cVar2;
  int iVar3;
  char *pcVar4;
  uint uVar5;
  char *pcVar6;
  char *pcVar7;
  undefined2 uVar8;
  int iVar9;
  int *piVar10;
  ulong *puVar11;
  int iVar12;
  char *pcVar13;
  bool bVar14;
  int local_24;
  char local_1f;
  char *pcVar15;
  char *pcVar16;
  char *local_16;
  int *local_14;
  char *local_12;
  int *local_10;
  char *local_e;
  char **local_c;
  
  FUN_1000_41cb();
  iVar12 = (int)((ulong)param_5 >> 0x10);
  piVar10 = (int *)param_5;
  if ((param_11 == (ulong *)0x0) || ((*param_11 & 1) == 0)) {
    bVar1 = false;
  }
  else {
    bVar1 = true;
  }
  if ((param_11 == (ulong *)0x0) || ((*param_11 & 2) == 0)) {
    cVar2 = '\0';
  }
  else {
    cVar2 = '\x01';
  }
  if (param_10 == (int *)0x0) {
    local_c = &local_16;
    local_12 = (char *)0x1000;
    pcVar13 = (char *)0x1000;
    local_14 = (int *)((char *)s_The_file_name_you_selected_is_to_1150_3ae3 + 0x34);
    // String constant reference
    local_10 = piVar10;
    local_e = (char *)iVar12;
    FUN_1000_480f();
  }
  else {
    local_c = &local_16;
    local_e = (char *)param_10._2_2_;
    local_10 = (int *)param_10;
    local_16 = (char *)0x1000;
    pcVar13 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
    // String constant reference
    local_14 = piVar10;
    local_12 = (char *)iVar12;
    FUN_1118_0de0();
  }
  local_e = local_16;
  iVar3 = (int)local_10 - (int)local_14;
  pcVar4 = (char *)((int)local_12 - (int)local_16);
  if (param_10 != (int *)0x0) {
    if (!bVar1) {
      iVar9 = (int)local_16 - *param_5 >> 0xf;
      pcVar13 = (char *)0x1000;
      local_c = (char **)((char *)s_The_file_name_you_entered_is_too_1150_3b70 + 0x1f);
      // String constant reference
      uVar5 = FUN_1000_395c();
      bVar14 = CARRY2(uVar5,(uint)param_6);
      param_6 = param_6 + uVar5;
      param_7 = (iVar9 + (uint)bVar14) * 0x100 + param_7;
    }
    if ((param_8 != (char *)0x0) && (!bVar1)) {
      iVar9 = (int)local_16 - *param_5 >> 0xf;
      pcVar13 = (char *)0x1000;
      local_c = (char **)((char *)s_GetSaveFileName_1150_3bc5 + 2);
      // String constant reference
      uVar5 = FUN_1000_395c();
      param_8 = (char *)CONCAT22((iVar9 + (uint)CARRY2(uVar5,(uint)(char *)param_8)) * 0x100 +
                                 (int)param_8._2_2_,(char *)param_8 + uVar5);
    }
  }
  local_e = (char *)0x3be2;
  local_c = (char **)pcVar13;
  pcVar6 = (char *)CREATECOMPATIBLEDC();
  local_c = (char **)0x0;
  local_e = (char *)s_AppEventMessage_1150_11da + 6;
  // String constant reference
  local_10 = (int *)0x3beb;
  pcVar13 = (char *)CREATECOMPATIBLEDC();
  if (param_9 == '\0') {
    pcVar7 = (char *)0x0;
  }
  else {
    local_e = (char *)0x0;
    local_10 = (int *)((char *)s_AppEventMessage_1150_11da + 6);
    // String constant reference
    local_12 = (char *)0x3bfb;
    pcVar7 = (char *)CREATECOMPATIBLEDC();
  }
  if ((((pcVar6 != (char *)0x0) && (pcVar13 != (char *)0x0)) && (0 < iVar3)) && (0 < (int)pcVar4)) {
    if (bVar1) {
      iVar9 = piVar10[1];
      local_16 = (char *)*param_5;
    }
    else {
      iVar9 = piVar10[1];
    }
    local_12 = (char *)-iVar9;
    local_14 = (int *)-(int)local_16;
    local_16 = (char *)0x0;
    local_10 = (int *)pcVar6;
    SETVIEWPORTORGEX((char *)s_AppEventMessage_1150_11da + 6,0);
    // String constant reference
    local_14 = (int *)param_4;
    local_16 = (char *)0x0;
    local_12 = pcVar6;
    SELECTPALETTE((char *)s_AppEventMessage_1150_11da + 6);
    // Select palette - Selects logical palette into DC
    // String constant reference
    local_16 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    pcVar16 = (char *)0x3c64;
    local_14 = (int *)pcVar6;
    REALIZEPALETTE();
    // Realize palette - Maps logical palette to system palette
    local_16 = pcVar16;
    if (param_8 == (char *)0x0) {
      pcVar13 = (char *)-(int)local_14;
      pcVar16 = (char *)-(int)pcVar16;
      pcVar15 = (char *)0x0;
      cVar2 = -0x20;
      SETVIEWPORTORGEX(0xe0,0,0,pcVar16,pcVar13);
    }
    else {
      if (cVar2 == '\0') {
        iVar12 = piVar10[1];
      }
      else {
        iVar12 = piVar10[1];
        pcVar16 = (char *)*param_5;
      }
      pcVar13 = (char *)-iVar12;
      pcVar16 = (char *)-(int)pcVar16;
      pcVar15 = (char *)0x0;
      cVar2 = -0x20;
      SETVIEWPORTORGEX(0xe0,0,0,pcVar16,pcVar13);
    }
    local_1f = '\x11';
    if (pcVar7 != (char *)0x0) {
      pcVar13 = pcVar7;
      SETVIEWPORTORGEX((char *)s_AppEventMessage_1150_11da + 6,0,0,-(int)local_16,-(int)local_14);
      // String constant reference
      pcVar16 = pcVar7;
      SELECTPALETTE(0xe0,0,param_4);
      // Select palette - Selects logical palette into DC
      pcVar15 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      cVar2 = -0x1a;
      local_1f = '<';
      REALIZEPALETTE((char *)s_AppEventMessage_1150_11da + 6,pcVar7);
      // Realize palette - Maps logical palette to system palette
      // String constant reference
    }
    puVar11 = (ulong *)param_11;
    uVar8 = (undefined2)((ulong)param_11 >> 0x10);
    if (local_1f == '\0') {
      local_10 = (int *)0x1;
      local_12 = (char *)0x8;
      local_14 = (int *)param_7;
      local_16 = param_6;
      pcVar13 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      local_e = pcVar4;
      local_c = (char **)pcVar16;
      iVar12 = CREATEBITMAP((char *)s_AppEventMessage_1150_11da + 6);
      // String constant reference
    }
    else if ((int)puVar11[1] == 0) {
      local_10 = (int *)0x1;
      local_12 = (char *)0x8;
      local_14 = (int *)param_7;
      local_16 = param_6;
      pcVar13 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      local_e = pcVar15;
      local_c = (char **)pcVar16;
      iVar12 = CREATEBITMAP((char *)s_AppEventMessage_1150_11da + 6);
      // String constant reference
      *(int *)(puVar11 + 1) = iVar12;
    }
    else {
      iVar12 = (int)puVar11[1];
    }
    local_10 = (int *)pcVar4;
    if (param_8 == (char *)0x0) {
      if (cVar2 == '\0') {
        local_e = (char *)0x0;
        local_12 = (char *)0x1;
        local_14 = (int *)0x1;
        pcVar13 = (char *)0x0;
        local_16 = (char *)0x0;
        local_24 = CREATEBITMAP((char *)s_AppEventMessage_1150_11da + 6,0);
        // String constant reference
      }
      else if (*(int *)((int)puVar11 + 6) == 0) {
        local_e = (char *)0x0;
        local_12 = (char *)0x1;
        local_14 = (int *)0x1;
        pcVar13 = (char *)0x0;
        local_16 = (char *)0x0;
        local_10 = (int *)pcVar15;
        local_24 = CREATEBITMAP((char *)s_AppEventMessage_1150_11da + 6,0);
        // String constant reference
        *(int *)((int)puVar11 + 6) = local_24;
      }
      else {
        local_24 = *(int *)((int)puVar11 + 6);
      }
    }
    else if (cVar2 == '\0') {
      local_e = (char *)0x0;
      local_12 = (char *)0x1;
      local_14 = (int *)0x1;
      local_16 = param_8._2_2_;
      pcVar13 = (char *)param_8;
      local_24 = CREATEBITMAP((char *)s_AppEventMessage_1150_11da + 6,(char *)param_8);
      // String constant reference
    }
    else if (*(int *)((int)puVar11 + 6) == 0) {
      local_e = (char *)0x0;
      local_12 = (char *)0x1;
      local_14 = (int *)0x1;
      local_16 = param_8._2_2_;
      pcVar13 = (char *)param_8;
      local_10 = (int *)pcVar15;
      local_24 = CREATEBITMAP((char *)s_AppEventMessage_1150_11da + 6,(char *)param_8);
      // String constant reference
      *(int *)((int)puVar11 + 6) = local_24;
    }
    else {
      local_24 = *(int *)((int)puVar11 + 6);
    }
    if (pcVar7 == (char *)0x0) {
      pcVar4 = (char *)0x0;
    }
    else {
      local_10 = (int *)param_1;
      local_16 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      pcVar13 = (char *)s_Speech__svPlaySpeech_1150_3dfe + 3;
      // String constant reference
      local_14 = (int *)pcVar4;
      local_12 = (char *)iVar3;
      pcVar4 = (char *)CREATECOMPATIBLEBITMAP();
    }
    if ((iVar12 != 0) && (local_24 != 0)) {
      local_14 = (int *)((char *)s_AppEventMessage_1150_11da + 6);
      // String constant reference
      local_16 = (char *)s_Speech__svPlaySpeech_xlate_1150_3e13 + 0xe;
      // String constant reference
      local_12 = (char *)iVar12;
      local_10 = (int *)pcVar6;
      uVar8 = SELECTOBJECT();
      local_14 = (int *)local_24;
      local_16 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      pcVar15 = (char *)s_Speech__svText2Phon_1150_3e2e + 1;
      // String constant reference
      local_12 = pcVar13;
      pcVar16 = (char *)SELECTOBJECT();
      if (pcVar4 == (char *)0x0) {
        iVar3 = 0;
      }
      else {
        pcVar15 = (char *)s_AppEventMessage_1150_11da + 6;
        // String constant reference
        local_16 = pcVar4;
        local_14 = (int *)pcVar7;
        iVar3 = SELECTOBJECT((char *)s_AppEventMessage_1150_11da + 6);
        // String constant reference
      }
      pcVar13 = pcVar15;
      if (param_8 == (char *)0x0) {
        local_e = (char *)local_c;
        local_14 = (int *)local_c;
        pcVar13 = (char *)0x8;
        local_16 = (char *)0x33;
        local_12 = pcVar15;
        local_10 = (int *)pcVar6;
        local_c = (char **)pcVar15;
        BITBLT((char *)s_AppEventMessage_1150_11da + 6,8);
        // String constant reference
      }
      if (pcVar4 != (char *)0x0) {
        local_e = (char *)local_c;
        local_10 = (int *)param_1;
        local_14 = (int *)local_c;
        pcVar13 = (char *)0x20;
        local_16 = (char *)0xcc;
        local_12 = pcVar7;
        local_c = (char **)pcVar7;
        BITBLT((char *)s_AppEventMessage_1150_11da + 6,0x20);
        // String constant reference
        param_1 = pcVar7;
      }
      pcVar7 = param_1;
      local_e = (char *)local_c;
      local_14 = (int *)local_c;
      local_16 = (char *)0xee;
      local_12 = pcVar7;
      local_10 = (int *)pcVar13;
      local_c = (char **)pcVar7;
      BITBLT((char *)s_AppEventMessage_1150_11da + 6,0x86);
      // String constant reference
      local_c = (char **)local_e;
      local_14 = (int *)local_e;
      pcVar13 = (char *)0x88;
      local_16 = pcVar7;
      local_12 = pcVar6;
      local_10 = (int *)pcVar7;
      local_e = pcVar7;
      BITBLT((char *)s_AppEventMessage_1150_11da + 6,0xc6,0x88);
      // String constant reference
      if (pcVar4 == (char *)0x0) {
        pcVar7 = (char *)0x0;
      }
      else {
        local_16 = (char *)local_c;
        cVar2 = '\x03';
        local_1f = '?';
        local_14 = (int *)pcVar7;
        local_12 = pcVar7;
        local_10 = (int *)pcVar7;
        BITBLT((char *)s_AppEventMessage_1150_11da + 6,0x20,0xcc,local_e);
        // String constant reference
        pcVar13 = local_e;
      }
      local_e = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      local_10 = (int *)0x3f10;
      local_c = (char **)uVar8;
      SELECTOBJECT();
      local_10 = (int *)((char *)s_AppEventMessage_1150_11da + 6);
      // String constant reference
      local_12 = (char *)0x3f1b;
      local_e = pcVar16;
      local_c = (char **)pcVar13;
      SELECTOBJECT();
      if (iVar3 != 0) {
        local_12 = (char *)s_AppEventMessage_1150_11da + 6;
        // String constant reference
        local_14 = (int *)((char *)s__s___s_error_1150_3f22 + 8);
        // String constant reference
        local_10 = (int *)iVar3;
        local_e = pcVar7;
        SELECTOBJECT();
      }
    }
    if ((iVar12 != 0) && (local_1f == '\0')) {
      local_12 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      local_14 = (int *)0x3f3e;
      local_10 = (int *)iVar12;
      DELETEOBJECT();
    }
    if ((local_24 != 0) && (cVar2 == '\0')) {
      local_10 = (int *)local_24;
      local_12 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      local_14 = (int *)0x3f52;
      DELETEOBJECT();
    }
    if (pcVar4 != (char *)0x0) {
      local_12 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      local_14 = (int *)0x3f60;
      local_10 = (int *)pcVar4;
      DELETEOBJECT();
    }
  }
  if (pcVar6 != (char *)0x0) {
    local_12 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    local_14 = (int *)0x3f6a;
    local_10 = (int *)pcVar6;
    DELETEOBJECT();
  }
  if (pcVar13 != (char *)0x0) {
    local_12 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    local_14 = (int *)0x3f78;
    local_10 = (int *)pcVar13;
    DELETEOBJECT();
  }
  if (pcVar7 != (char *)0x0) {
    local_12 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    local_14 = (int *)0x3f82;
    local_10 = (int *)pcVar7;
    DELETEOBJECT();
  }
  return;
}



