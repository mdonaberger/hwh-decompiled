//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:31ac_FUN_1098_31ac.c
// Function: 1098:31ac_FUN_1098_31ac
// Address: 1098:31ac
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

/* Function: FUN_1098_31ac at 1098:31ac */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_31ac(undefined2 param_1,undefined2 param_2,undefined2 param_3,int *param_4,int *param_5,
             uint param_6,int param_7,undefined4 param_8,int *param_9,ulong *param_10)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  int *piVar4;
  int iVar5;
  int *piVar6;
  ulong *puVar7;
  int iVar8;
  undefined2 uVar9;
  char *pcVar10;
  char *unaff_SS;
  // Register variable - x86 register passed by caller
  bool bVar11;
  char *pcVar12;
  int *piVar13;
  char *pcVar14;
  int *piVar15;
  int *local_10;
  int *local_e;
  int **local_c;
  
  FUN_1000_41cb();
  iVar8 = (int)((ulong)param_5 >> 0x10);
  piVar6 = (int *)param_5;
  if ((param_10 == (ulong *)0x0) || ((*param_10 & 1) == 0)) {
    cVar1 = '\0';
  }
  else {
    cVar1 = '\x01';
  }
  if (param_9 == (int *)0x0) {
    local_c = &local_10;
    pcVar10 = (char *)0x1000;
    local_10 = piVar6;
    local_e = (int *)iVar8;
    FUN_1000_480f();
  }
  else {
    local_c = &local_10;
    local_e = (int *)param_9._2_2_;
    local_10 = (int *)param_9;
    cVar1 = '\x10';
    pcVar10 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
    // String constant reference
    FUN_1118_0de0(piVar6,iVar8);
    if (cVar1 == '\0') {
      iVar5 = (int)local_10 - *param_5 >> 0xf;
      unaff_SS = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
      // String constant reference
      pcVar10 = (char *)0x1000;
      local_c = (int **)((char *)s_Refresh_Window_1150_3245 + 10);
      // String constant reference
      uVar2 = FUN_1000_395c();
      bVar11 = CARRY2(uVar2,param_6);
      param_6 = uVar2 + param_6;
      param_7 = (iVar5 + (uint)bVar11) * 0x100 + param_7;
    }
  }
  iVar5 = (int)unaff_SS - (int)local_e;
  iVar3 = (int)local_c - (int)local_10;
  local_e = (int *)((char *)s_Refresh_gDressed___Causes_Refres_1150_327b + 0x17);
  // String constant reference
  local_c = (int **)pcVar10;
  piVar4 = (int *)CREATECOMPATIBLEDC();
  if (((piVar4 != (int *)0x0) && (0 < iVar5)) && (0 < iVar3)) {
    if (cVar1 == '\0') {
      iVar8 = piVar6[1];
    }
    else {
      iVar8 = piVar6[1];
      local_10 = (int *)*param_5;
    }
    local_e = (int *)-iVar8;
    local_10 = (int *)-(int)local_10;
    pcVar12 = (char *)s_Use_Sound_Spooling_1150_32d6 + 8;
    // String constant reference
    local_c = (int **)piVar4;
    SETVIEWPORTORGEX((char *)s_AppEventMessage_1150_11da + 6,0);
    // String constant reference
    local_10 = param_4;
    cVar1 = '2';
    local_e = piVar4;
    SELECTPALETTE((char *)s_AppEventMessage_1150_11da + 6,0);
    // Select palette - Selects logical palette into DC
    // String constant reference
    pcVar14 = (char *)s_Log_Movie_Playback_1150_32e9 + 6;
    // String constant reference
    pcVar10 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    local_10 = piVar4;
    REALIZEPALETTE();
    // Realize palette - Maps logical palette to system palette
    if (cVar1 == '\0') {
      iVar8 = CREATEBITMAP((char *)s_AppEventMessage_1150_11da + 6,param_6,param_7,8,1,iVar3);
      // String constant reference
      pcVar10 = pcVar12;
    }
    else {
      uVar9 = (undefined2)((ulong)param_10 >> 0x10);
      puVar7 = (ulong *)param_10;
      if ((int)puVar7[1] == 0) {
        pcVar10 = pcVar12;
        iVar8 = CREATEBITMAP((char *)s_AppEventMessage_1150_11da + 6,param_6,param_7,8,1,pcVar14);
        // String constant reference
        *(int *)(puVar7 + 1) = iVar8;
      }
      else {
        iVar8 = (int)puVar7[1];
      }
    }
    if (iVar8 != 0) {
      piVar15 = (int *)CONCAT22(pcVar10,piVar4);
      SELECTOBJECT((char *)s_AppEventMessage_1150_11da + 6,iVar8);
      // String constant reference
      piVar6 = local_10;
      BITBLT((char *)s_AppEventMessage_1150_11da + 6,param_8,local_10,local_e,piVar4,iVar3,iVar5,
      // String constant reference
             local_10,local_e);
      piVar13 = piVar4;
      SELECTOBJECT((char *)s_AppEventMessage_1150_11da + 6,piVar6);
      // String constant reference
      if ((char)((uint)param_1 >> 8) == '\0') {
        DELETEOBJECT((char *)s_AppEventMessage_1150_11da + 6,iVar8,piVar13,param_1,piVar15);
        // String constant reference
      }
    }
    DELETEOBJECT((char *)s_AppEventMessage_1150_11da + 6,piVar4);
    // String constant reference
  }
  return;
}



