//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:361a_FUN_1098_361a.c
// Function: 1098:361a_FUN_1098_361a
// Address: 1098:361a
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

/* Function: FUN_1098_361a at 1098:361a */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_361a(undefined2 param_1,undefined2 param_2,undefined2 param_3,int param_4,int param_5,
             int param_6,char *param_7,char *param_8,undefined2 param_9,long param_10,char param_11)

{
  int iVar1;
  char *pcVar2;
  char *unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_44e [40];
  ulong local_426;
  char *pcStack_2c;
  char *local_2a;
  undefined2 uStack_28;
  undefined2 uStack_26;
  undefined2 uStack_24;
  undefined1 *local_22;
  char *local_1e;
  char *local_1c;
  char *local_1a;
  char *local_18;
  char *pcVar3;
  char **local_14;
  char *pcVar4;
  undefined4 local_10;
  undefined1 *local_c;
  
  FUN_1000_41cb();
  local_c = (undefined1 *)param_4;
  local_10 = 0;
  pcVar3 = (char *)0x1000;
  local_18 = (char *)s_this_application_could_not_find_t_1150_35c0 + 0x83;
  // String constant reference
  FUN_1118_0c32();
  if (param_10 == 0) {
    local_c = &stack0xffea;
    local_10._0_2_ = param_6;
    local_10._2_2_ = param_7;
    pcVar2 = (char *)0x1000;
    local_14 = (char **)((char *)s_is_unable_to_access_the_file___1150_368c + 0x1f);
    // String constant reference
    pcVar4 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
    // String constant reference
    FUN_1000_480f();
    local_1e = local_10._2_2_;
  }
  else {
    local_c = &stack0xffea;
    local_10 = param_10;
    local_18 = (char *)s_this_application_could_not_find_t_1150_35c0 + 0xa3;
    // String constant reference
    FUN_1118_0de0();
    local_1e = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
    // String constant reference
    local_1c = (char *)param_6;
    local_1a = param_7;
    local_c = (undefined1 *)((int)&local_10 + 2);
    local_10._0_2_ = param_6;
    local_10._2_2_ = param_7;
    local_14 = &local_1e;
    pcVar3 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
    // String constant reference
    pcVar2 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
    // String constant reference
    local_18 = (char *)s_is_unable_to_access_the_file___1150_368c + 7;
    // String constant reference
    FUN_1118_10f5();
    pcVar4 = unaff_SS;
  }
  iVar1 = (int)local_10 - (int)local_14;
  if ((0 < iVar1) && (0 < (int)pcVar4 - (int)pcVar3)) {
    local_c = (undefined1 *)param_2;
    local_10 = (long)param_5;
    local_18 = local_44e;
    local_1c = (char *)s_requires_16_bit_sound__Your_syst_1150_36e5 + 0x1a;
    // String constant reference
    local_1a = pcVar2;
    FUN_1098_2f32();
    _local_22 = (undefined1 *)((ulong)_local_22 & 0xff000000);
    local_426 = (ulong)_local_22;
    local_c = (undefined1 *)param_4;
    pcVar3 = unaff_SS;
    if (param_11 != '\0') {
      pcVar3 = (char *)(param_4 >> 0xf);
    }
    local_10 = CONCAT22(pcVar3,iVar1);
    local_18 = (char *)((int)local_18 - (int)local_1c);
    local_1a = (char *)((int)local_1a - (int)local_1e);
    local_1c = (char *)param_9;
    local_1e = param_8;
    _local_22 = (undefined1 *)CONCAT22(unaff_SS,local_44e);
    uStack_24 = 0;
    uStack_28 = 0x20;
    uStack_26 = 0xcc;
    pcStack_2c = (char *)s_Quitting_1150_3775 + 10;
    // String constant reference
    local_2a = pcVar2;
    STRETCHDIBITS();
  }
  return;
}



