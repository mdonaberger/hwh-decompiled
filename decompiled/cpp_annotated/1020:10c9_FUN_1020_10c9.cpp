//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:10c9_FUN_1020_10c9.c
// Function: 1020:10c9_FUN_1020_10c9
// Address: 1020:10c9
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

/* Function: FUN_1020_10c9 at 1020:10c9 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_10c9(undefined4 *param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *in_DX;
  // Register variable - x86 register passed by caller
  undefined2 *extraout_DX;
  undefined4 *puVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_ac;
  undefined2 *local_aa;
  undefined4 local_a8;
  undefined1 local_a4;
  undefined4 local_98;
  undefined1 local_94 [124];
  char *pcStack_18;
  undefined2 uStack_16;
  char *pcStack_14;
  char *pcStack_12;
  undefined2 *puStack_10;
  
  FUN_1000_41cb();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  puStack_10 = *(undefined2 **)param_1;
  pcStack_12 = (char *)0x1000;
  pcStack_14 = (char *)s_No_room_for_animation_record_1150_10ec + 6;
  // String constant reference
  iVar2 = FUN_1080_0347();
  if ((iVar2 < 0) || (9 < iVar2)) {
    *(undefined2 *)(puVar3 + 1) = 1;
    uVar6 = (undefined2)((ulong)*param_1 >> 0x10);
    iVar2 = (int)*param_1;
    uVar1 = *(undefined2 *)(iVar2 + 0x14);
    *(undefined2 *)(puVar3 + 2) = *(undefined2 *)(iVar2 + 0x16);
    *(undefined2 *)((int)puVar3 + 6) = uVar1;
    *(undefined4 *)((int)puVar3 + 10) = *(undefined4 *)((int)*param_1 + 0x18);
    puStack_10 = *(undefined2 **)param_1;
    pcStack_12 = (char *)0x1080;
    pcStack_14 = (char *)s_0123456789ABCDEFid_hd_1150_1250 + 0x14;
    // String constant reference
    FUN_1020_01b0();
    puStack_10 = (undefined2 *)((int)puVar3 + 0xe);
    pcStack_12 = (char *)0x1080;
    pcStack_14 = (char *)s_Assert_Failed__Line__d_in__s___s_1150_1268 + 0x1b;
    // String constant reference
    FUN_1000_480f();
  }
  else {
    *(int *)0x5656 = iVar2;
    for (iVar4 = 0; iVar4 < iVar2; iVar4 = iVar4 + 1) {
      local_ac = FUN_10f0_2a32();
      local_a8 = *(undefined4 *)((int)&local_98 + iVar4 * 0xf);
      local_a4 = local_94[iVar4 * 0xf];
      puStack_10 = (undefined2 *)(local_94 + iVar4 * 0xf + 1);
      pcStack_12 = (char *)s_No_room_for_animation_record_1150_10ec + 4;
      // String constant reference
      pcStack_14 = (char *)s_thing_>what_is_bad__1150_1166 + 6;
      // String constant reference
      local_aa = in_DX;
      FUN_1000_480f();
      *(undefined2 **)(puVar3 + iVar4 * 4 + 2) = local_aa;
      *(undefined2 *)((int)puVar3 + iVar4 * 0x10 + 6) = local_ac;
      *(undefined4 *)((int)puVar3 + iVar4 * 0x10 + 10) = local_a8;
      puStack_10 = &local_ac;
      pcStack_12 = (char *)0x1000;
      pcStack_14 = (char *)s_Sizes_are_different_1150_11b3 + 2;
      // String constant reference
      FUN_1020_020e();
      if (iVar4 == 0) {
        puStack_10 = (undefined2 *)((int)puVar3 + 0xe);
        pcStack_12 = (char *)0x1000;
        pcStack_14 = (char *)s_AppEventMessage_1150_11da + 5;
        // String constant reference
        FUN_1000_480f();
        in_DX = extraout_DX;
      }
      else {
        in_DX = (undefined2 *)((int)puVar3 + iVar4 * 0x10 + 0xe);
        pcStack_14 = (char *)((int)puVar3 + 0xa6);
        uStack_16 = 0x1000;
        pcStack_18 = (char *)s_Failure_with_no_catch_block_acti_1150_11fa + 0x11;
        // String constant reference
        pcStack_12 = (char *)uVar5;
        puStack_10 = in_DX;
        FUN_1118_0d34();
      }
    }
  }
  return;
}



