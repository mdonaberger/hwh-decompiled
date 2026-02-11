//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1108:020c_SDLOGWINPROC.c
// Function: 1108:020c_SDLOGWINPROC
// Address: 1108:020c
// Segment: 1108 - Unknown segment
//
// Description:
//   Application function - Part of Hollywood High game logic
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

/* Function: SDLOGWINPROC at 1108:020c */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far SDLOGWINPROC(undefined4 param_1,int param_2,uint param_3)

{
  undefined4 uVar1;
  int *piVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  char *pcVar8;
  char *pcVar9;
  int unaff_SS;
  // Register variable - x86 register passed by caller
  long lVar10;
  int local_62;
  undefined2 local_2c;
  undefined2 local_2a;
  undefined4 local_28;
  undefined4 local_24;
  int *local_20;
  undefined4 local_1c;
  char *local_18;
  char *pcVar11;
  
  FUN_1000_41cb();
  lVar10 = GETWINDOWLONG();
  // Get window long - Retrieves 32-bit window property
  uVar6 = (undefined2)((ulong)lVar10 >> 0x10);
  iVar7 = (int)lVar10;
  if (lVar10 != 0) {
    *(undefined2 *)(iVar7 + 0x24) = 0;
  }
  uVar3 = (uint)((ulong)param_1 >> 0x10);
  if (param_3 == 0x2c) {
    iVar7 = FUN_1108_01a1();
    local_1c = (int *)CONCAT22(uVar6,iVar7);
    if (local_1c == (int *)0x0) {
      return 1;
    }
    *(undefined2 *)(param_2 + 6) = *(undefined2 *)((int)*(undefined4 *)(iVar7 + 4) + 0x12);
    *(undefined2 *)(param_2 + 8) = *(undefined2 *)((int)*(undefined4 *)(iVar7 + 4) + 0x14);
    return 1;
  }
  if (param_3 < 0x2d) {
    if (param_3 == 0x10) {
      FUN_1108_2124();
      return 1;
    }
    if (param_3 < 0x11) {
      if (param_3 == 2) {
        KILLTIMER();
        return 1;
      }
      if (param_3 == 0xf) {
        BEGINPAINT();
        // Begin paint - Prepares window for painting
        FUN_1098_0b24();
        local_2c = 4;
        local_2a = 4;
        local_28 = CONCAT22(*(int *)((int)*(undefined4 *)(local_62 + 8) + 0x12) + 4,
                            *(int *)((int)*(undefined4 *)(local_62 + 8) + 0x14) + 4);
        FUN_1090_0000();
        pcVar11 = (char *)&local_2c;
        FUN_1098_16d0();
        if (((CONCAT22(pcVar11,unaff_SS) != 0) && (*(long *)(unaff_SS + 8) != 0)) &&
           (*(int *)((int)*(undefined4 *)(unaff_SS + 8) + 8) != 0)) {
          FUN_10f0_2a0f();
          local_18 = (char *)s_No_room_for_animation_record_1150_10ec + 4;
          // String constant reference
          local_1c = (int *)CONCAT22(0x89f,(int *)local_1c);
          FUN_10f0_1688();
          pcVar11 = (char *)s_No_room_for_animation_record_1150_10ec + 4;
          // String constant reference
          unaff_SS = 0x8b2;
          FUN_10f0_370a();
        }
        local_24 = (int *)*(undefined4 *)(unaff_SS + 0x10);
        for (iVar7 = 0; iVar7 < *(int *)((int)*(undefined4 *)(unaff_SS + 0xc) + 4);
            iVar7 = iVar7 + 1) {
          local_1c = local_24;
          piVar2 = (int *)local_24;
          local_24 = (int *)CONCAT22(local_24._2_2_,(int *)((int)(int *)local_24 + *local_24 + 2));
          if (piVar2[7] == 0x1a) {
            pcVar11 = (char *)0x0;
            uVar1 = *(undefined4 *)(piVar2 + 2);
            unaff_SS = *(int *)((int)uVar1 + 6);
            FUN_10c0_05af();
          }
        }
        FUN_1098_1744();
        FUN_1090_003a();
        FUN_1098_0be7();
        ENDPAINT();
        // End paint - Ends painting operation
        return 1;
      }
    }
    else if (param_3 == 0x2b) {
      uVar5 = FUN_1108_0128();
      local_1c = (int *)CONCAT22(uVar6,uVar5);
      if (local_1c == (int *)0x0) {
        return 1;
      }
      FUN_1098_0b24();
      local_28 = 0;
      local_2c = FUN_10f0_2a0f();
      local_18 = (char *)s_No_room_for_animation_record_1150_10ec + 4;
      // String constant reference
      local_1c._2_2_ = 0x6d2;
      local_2a = uVar6;
      FUN_10f0_1688();
      FUN_10f0_370a();
      FUN_1098_0be7();
      local_18 = (char *)0x1098;
      local_1c._2_2_ = 0x712;
      SETRECT();
      // Set rect - Initializes rectangle
      if ((*(byte *)((int)param_1 + 8) & 0x10) == 0) {
        return 1;
      }
      local_18 = (char *)(*(int *)((int)*(undefined4 *)((int)(int *)local_1c + 4) + 0x14) + -8);
      local_1c = (int *)0x11e007c1;
      SETRECT();
      // Set rect - Initializes rectangle
      local_18 = (char *)0x7d2;
      DRAWFOCUSRECT();
      // Draw focus rect - Draws focus rectangle
      return 1;
    }
  }
  else {
    if (param_3 == 0x202) {
LAB_1108_0531:
      *(undefined2 *)(iVar7 + 0x24) = 1;
      local_24 = (int *)*(undefined4 *)(iVar7 + 0x10);
      iVar7 = 0;
      while( true ) {
        uVar6 = (undefined2)((ulong)lVar10 >> 0x10);
        iVar4 = (int)lVar10;
        if (*(int *)((int)*(undefined4 *)(iVar4 + 0xc) + 4) <= iVar7) break;
        local_1c = local_24;
        piVar2 = (int *)local_24;
        local_24 = (int *)CONCAT22(local_24._2_2_,(int *)((int)(int *)local_24 + *local_24 + 2));
        if (piVar2[7] == 0x11) {
          *(int *)(iVar4 + 0x22) = piVar2[5];
          iVar4 = *(int *)(iVar4 + 0x22);
          lVar10 = CONCAT22(iVar4,iVar4);
          FUN_1080_05af();
          uVar6 = (undefined2)((ulong)local_1c >> 0x10);
          if ((*(ulong *)((int *)local_1c + 10) & 4) != 0) {
            *(int *)(iVar4 + 0x26) = ((int *)local_1c)[5];
            lVar10 = CONCAT22(iVar4,0x1080);
            FUN_1108_2124();
          }
        }
        iVar7 = iVar7 + 1;
      }
      return 1;
    }
    if (param_3 < 0x203) {
      if (param_3 == 0x111) {
        uVar5 = uVar6;
        local_18 = (char *)uVar3;
        iVar4 = FUN_1108_0128();
        local_1c = (int *)CONCAT22(uVar5,iVar4);
        if (local_1c == (int *)0x0) {
          return 1;
        }
        *(undefined2 *)(iVar7 + 0x22) = *(undefined2 *)(iVar4 + 10);
        switch(*(undefined2 *)(iVar4 + 0xe)) {
        case 0xc:
          if (local_18 == (char *)0x0) {
            *(undefined2 *)(iVar7 + 0x24) = 1;
            iVar7 = *(int *)(iVar7 + 0x22);
            FUN_1080_05af();
            uVar6 = (undefined2)((ulong)local_1c >> 0x10);
            if ((*(ulong *)((int)local_1c + 0x14) & 4) != 0) {
              *(undefined2 *)(iVar7 + 0x26) = *(undefined2 *)((int)local_1c + 10);
              FUN_1108_2124();
            }
          }
          break;
        case 0xd:
          if (local_18 == (char *)0x0) {
            *(undefined2 *)(iVar7 + 0x24) = 1;
            FUN_1080_05af();
          }
          break;
        case 0xe:
          if (local_18 == (char *)0x0) {
            pcVar11 = (char *)*(int *)(iVar4 + 0xc);
            if (pcVar11 != (char *)0x0) {
              local_24 = (int *)*(undefined4 *)(iVar7 + 0x10);
              pcVar9 = (char *)s_No_room_for_animation_record_1150_10ec + 0x1c;
              // String constant reference
              for (iVar7 = 0; uVar1 = *(undefined4 *)((int)lVar10 + 0xc),
                  iVar7 < *(int *)((int)uVar1 + 4); iVar7 = iVar7 + 1) {
                local_20 = local_24;
                piVar2 = (int *)local_24;
                local_24 = (int *)CONCAT22(local_24._2_2_,
                                           (int *)((int)(int *)local_24 + *local_24 + 2));
                pcVar8 = pcVar9;
                if (((char *)piVar2[6] == pcVar11) && (piVar2[5] != *(int *)((int)local_1c + 10))) {
                  lVar10 = 0x4010000;
                  pcVar8 = (char *)s_AppEventMessage_1150_11da + 6;
                  // String constant reference
                  local_18 = (char *)0x423;
                  SENDMESSAGE();
                  // Send message - Sends message to window procedure (synchronous)
                  pcVar11 = pcVar9;
                }
                pcVar9 = pcVar8;
              }
            }
            local_18 = (char *)0x441;
            SENDMESSAGE();
            // Send message - Sends message to window procedure (synchronous)
            _DAT_0401_0025 = 1;
            local_18 = (char *)0x463;
            FUN_1080_05af();
          }
          break;
        default:
          break;
        case 0x12:
          switch(local_18) {
          case (char *)0x1:
          case (char *)0x2:
            *(undefined2 *)(iVar7 + 0x24) = 1;
            break;
          default:
            return 1;
          case (char *)0x4:
            return 1;
          case (char *)0x5:
            *(undefined2 *)(iVar7 + 0x24) = 3;
          }
          FUN_1080_05af();
          break;
        case 0x13:
        case 0x1a:
          if (local_18 == (char *)0x9) {
            *(undefined2 *)(iVar7 + 0x24) = 1;
            FUN_1080_05af();
          }
          break;
        case 0x14:
          break;
        case 0x15:
          break;
        case 0x17:
          if ((local_18 != (char *)0x500) && (local_18 < 0x501)) {
            if (local_18 == (char *)0x300) {
              *(undefined2 *)(iVar7 + 0x24) = 2;
            }
            else {
              if (0x300 < local_18) {
                return 1;
              }
              if (local_18 == (char *)0x100) {
                return 1;
              }
              if (local_18 != (char *)0x200) {
                return 1;
              }
              *(undefined2 *)(iVar7 + 0x24) = 3;
            }
            FUN_1080_05af();
          }
          break;
        case 0x18:
        }
        return 1;
      }
      if (param_3 == 0x113) {
        FUN_10e0_0bd2();
        KILLTIMER();
        _DAT_0063_1104 = 4;
        _DAT_0063_1102 = 99;
        local_18 = (char *)0x97c;
        FUN_1080_05af();
        local_18 = (char *)0x1080;
        local_1c = (int *)CONCAT22(0x98f,(int *)local_1c);
        iVar7 = SETTIMER();
        if (iVar7 != 99) {
          local_18 = (char *)s_Dialog_timer_not_set_1150_3330;
          // String constant reference
          local_1c = (int *)0x11e009a3;
          FUN_1050_19ba();
        }
        return 0;
      }
    }
    else if (param_3 == 0x205) goto LAB_1108_0531;
  }
  local_18 = (char *)0x9e1;
  uVar6 = DEFWINDOWPROC();
  // Default window procedure - Provides default message handling
  return uVar6;
}



