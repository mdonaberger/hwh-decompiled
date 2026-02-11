//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:125e_FUN_1098_125e.c
// Function: 1098:125e_FUN_1098_125e
// Address: 1098:125e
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

/* Function: FUN_1098_125e at 1098:125e */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_125e(long param_1,long param_2,char param_3,char param_4)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar3;
  int unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  char *pcVar5;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char *local_14;
  char *local_12;
  char *local_10;
  char **local_e;
  long local_c;
  undefined2 uStack_a;
  
  pcVar5 = (char *)0x1000;
  FUN_1000_41cb();
  if (*(int *)((int)*(undefined4 *)0x1498 + 2) != 0) {
    if ((param_1 == 0) && (param_2 == 0)) {
      if (*(long *)((int)*(undefined4 *)0x1498 + 0x1f) != 0) {
        local_e = (char **)((char *)s_bad_region_1150_12a6 + 3);
        // String constant reference
        FUN_1128_0060();
        *(undefined4 *)((int)*(undefined4 *)0x1498 + 0x1f) = 0;
      }
      local_e = (char **)((char *)s_bad_region_1150_12c0 + 8);
      // String constant reference
      SELECTCLIPRGN();
    }
    else {
      if (*(long *)((int)*(undefined4 *)0x1498 + 0x1f) == 0) {
        param_3 = '\0';
        pcVar5 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
        // String constant reference
        uVar2 = FUN_1128_0000();
        uVar4 = (undefined2)((ulong)*(undefined4 *)0x1498 >> 0x10);
        iVar3 = (int)*(undefined4 *)0x1498;
        *(undefined2 *)(iVar3 + 0x21) = in_DX;
        *(undefined2 *)(iVar3 + 0x1f) = uVar2;
      }
      if (*(long *)((int)*(undefined4 *)0x1498 + 0x1f) != 0) {
        if (param_4 != '\0') {
          local_e = (char **)*(undefined2 *)0x1498;
          local_12 = (char *)0x1319;
          local_10 = pcVar5;
          FUN_1098_11f8();
        }
        if (param_3 == '\0') {
          if (param_1 == 0) {
            if (param_2 != 0) {
              local_e = (char **)*(undefined2 *)((int)*(undefined4 *)0x1498 + 0x1f);
              local_12 = (char *)s_BEGIN_DISPOSE_1150_144e + 7;
              // String constant reference
              local_10 = pcVar5;
              FUN_1128_0432();
              unaff_SI = 0;
              local_10 = (char *)*(undefined2 *)((int)param_2 + 2);
            }
          }
          else {
            local_e = (char **)(undefined2)param_1;
            local_12 = (char *)0x13d0;
            local_10 = pcVar5;
            FUN_1128_0393();
            local_e = (char **)((char *)s_GButtonOpForState_saving_bits_an_1150_13d6 + 0xe);
            // String constant reference
            unaff_SI = FUN_1128_078b();
            if (unaff_SI == 0) {
              uVar1 = *(undefined4 *)*(undefined4 *)((int)*(undefined4 *)0x1498 + 0x1f);
              local_10 = (char *)*(undefined2 *)((int)uVar1 + 4);
            }
          }
          if (unaff_SI == 0) {
            local_e = (char **)0x149f;
            CREATERECTRGNINDIRECT();
            local_e = (char **)((char *)s_AppEventMessage_1150_11da + 6);
            // String constant reference
            local_10 = (char *)0x14af;
            SELECTCLIPRGN();
            local_e = (char **)((char *)s_AppEventMessage_1150_11da + 6);
            // String constant reference
            local_10 = (char *)s_AdjustColorTable_indicates_ctbl_a_1150_14b0 + 5;
            // String constant reference
            DELETEOBJECT();
            local_12 = (char *)unaff_SS;
          }
          else {
            uVar2 = *(undefined2 *)((int)*(undefined4 *)0x1498 + 2);
            local_e = (char **)((char *)s_END_HIDE_1150_148b + 8);
            // String constant reference
            SELECTCLIPRGN();
            local_12 = (char *)uVar2;
          }
          local_e = (char **)*(undefined2 *)((int)*(undefined4 *)0x1498 + 2);
          local_10 = (char *)0x0;
          local_14 = (char *)s_AppEventMessage_1150_11da + 6;
          // String constant reference
          OFFSETCLIPRGN();
        }
        else {
          uVar2 = FUN_1128_0000();
          local_c = CONCAT22(in_DX,uVar2);
          if (local_c != 0) {
            local_e = (char **)(int)param_2;
            local_10 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
            // String constant reference
            local_12 = (char *)s_Call_to_null_engine_api__1150_133c + 0xb;
            // String constant reference
            FUN_1128_0432();
            local_e = (char **)*(undefined2 *)((int)*(undefined4 *)0x1498 + 0x1f);
            uVar2 = (undefined2)((ulong)*(undefined4 *)0x1498 >> 0x10);
            iVar3 = (int)*(undefined4 *)0x1498;
            local_10 = (char *)*(undefined2 *)(iVar3 + 0x21);
            local_12 = (char *)*(undefined2 *)(iVar3 + 0x1f);
            local_14 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
            // String constant reference
            FUN_1128_04d4();
            local_e = (char **)(int)param_2;
            local_10 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
            // String constant reference
            local_12 = (char *)0x1383;
            FUN_1000_480f();
            local_e = &local_14;
            local_10 = (char *)0x1000;
            local_12 = (char *)s_Alternate_Directory_1150_138c + 7;
            // String constant reference
            FUN_1118_0cfe();
            local_12 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
            // String constant reference
            local_14 = (char *)s_GetPopupId_returned_invalid_id_1150_13a0 + 0xf;
            // String constant reference
            INTERSECTCLIPRECT();
          }
        }
      }
    }
  }
  return;
}



