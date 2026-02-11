/* Function: @WNDPROC$QPX6HWND__UIUIL at 1110:0c19 */

uint __stdcall16far _WNDPROC_QPX6HWND__UIUIL(ulong param_1,int param_2,uint param_3,int param_4)

{
  bool bVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int in_DX;
  undefined2 unaff_SS;
  bool local_37;
  long local_2a;
  int iVar6;
  
  FUN_1000_41cb();
  uVar5 = 0;
  local_37 = true;
  iVar3 = (int)param_1;
  iVar6 = (int)(param_1 >> 0x10);
  cVar2 = FUN_1130_0832();
  if (cVar2 == '\0') {
    return 0;
  }
  FUN_1000_4a6b();
  cVar2 = FUN_1038_00d0();
  if (cVar2 != '\0') goto LAB_1110_132a;
  if (param_3 == 0x102) {
    if ((param_1 & 0x80000000) == 0) {
LAB_1110_1188:
      FUN_1110_1c5c();
      FUN_1110_0b79();
      FUN_1058_0134();
      FUN_1110_0be0();
    }
    local_37 = false;
    goto LAB_1110_132a;
  }
  if (param_3 < 0x103) {
    if (param_3 == 8) {
      bVar1 = false;
LAB_1110_0d84:
      uVar5 = DEFWINDOWPROC();
      if (bVar1) {
        if (*(long *)0x62da != 0) {
          FUN_1128_0f01();
          FUN_1128_0f01();
          SETWINDOWPOS();
        }
        FUN_1110_0b0c();
        FUN_1058_01a0();
      }
      else {
        iVar3 = GETPARENT();
        if (iVar3 != param_4) {
          FUN_1110_0b0c();
          FUN_1058_01a0();
          FUN_1088_148b();
        }
      }
      local_37 = false;
      goto LAB_1110_132a;
    }
    if (param_3 < 9) {
      switch(param_3) {
      case 1:
        FUN_1110_0265();
        FUN_1128_09da();
        local_37 = false;
        break;
      case 2:
        FUN_1110_02fe();
        FUN_1128_0eb2();
        POSTQUITMESSAGE();
        local_37 = false;
        break;
      case 3:
        if (*(int *)0x3422 != 0) {
          SENDMESSAGE();
          *(undefined2 *)0x3422 = 0;
        }
        break;
      default:
        goto switchD_1110_0ca0_caseD_4;
      case 5:
        FUN_1128_0f40();
        iVar3 = FUN_1128_0fdb();
        if (iVar3 != 0 || in_DX != 0) {
          FUN_1110_0b79();
          FUN_1058_01d0();
          FUN_1110_0be0();
        }
        local_37 = false;
        break;
      case 7:
        bVar1 = true;
        goto LAB_1110_0d84;
      }
    }
    else {
      if (param_3 == 0x20) {
        if ((param_2 == param_4) && (iVar3 == 1)) {
          GETMESSAGEPOS();
          FUN_1110_0b79();
          FUN_1110_16c4();
          FUN_1058_00aa();
          FUN_1110_0be0();
          local_37 = false;
        }
        goto LAB_1110_132a;
      }
      if (param_3 < 0x21) {
        if (param_3 == 0xf) {
          BEGINPAINT();
          FUN_1110_0b79();
          if (*(int *)0xb5c == 0) {
            FUN_1058_016e();
          }
          FUN_1110_0be0();
          ENDPAINT();
          local_37 = false;
          goto LAB_1110_132a;
        }
        if (param_3 == 0x1c) {
          if ((*(int *)0x3422 != 0) && ((char)param_2 != '\0')) {
            SENDMESSAGE();
            *(undefined2 *)0x3422 = 0;
          }
          if (((char)param_2 == '\0') && (*(char *)0x3421 != '\0')) {
            FUN_1058_025b();
          }
          FUN_1110_139c();
          if (((char)param_2 != '\0') && (*(char *)0x3421 == '\0')) {
            FUN_1098_0f54();
            if (local_2a != 0) {
              FUN_1098_05cf();
            }
            FUN_1058_0283();
          }
          *(char *)0x3421 = (char)param_2;
          goto LAB_1110_132a;
        }
      }
      else {
        if (param_3 == 0x24) {
          uVar5 = DEFWINDOWPROC();
          iVar4 = GETSYSTEMMETRICS();
          *(int *)(iVar3 + 0x12) = *(int *)(iVar3 + 0x12) + iVar4;
          local_37 = false;
          goto LAB_1110_132a;
        }
        if (param_3 == 0x100) {
          switch(param_2) {
          case 0x21:
            break;
          case 0x22:
            break;
          case 0x23:
            break;
          case 0x24:
            break;
          case 0x25:
            break;
          case 0x26:
            break;
          case 0x27:
            break;
          case 0x28:
            break;
          default:
            local_37 = false;
            goto LAB_1110_132a;
          case 0x2e:
          }
          goto LAB_1110_1188;
        }
      }
switchD_1110_0ca0_caseD_4:
      local_37 = param_3 == *(uint *)((char *)s__scrollbar_1150_200b + 0xb);
      if (local_37) {
        FUN_10e0_09be();
      }
      uVar5 = (uint)local_37;
      local_37 = !local_37;
    }
    goto LAB_1110_132a;
  }
  if (param_3 == 0x202) {
    FUN_1110_145a();
    local_37 = false;
    goto LAB_1110_132a;
  }
  if (0x202 < param_3) {
    if (param_3 == 0x3bb) {
      uVar5 = FUN_10e0_0e8c();
      local_37 = false;
      goto LAB_1110_132a;
    }
    if (param_3 < 0x3bc) {
      if (param_3 == 0x203) {
LAB_1110_103e:
        if (*(int *)0x3422 == 0) {
          if (param_3 == 0x201) {
            *(undefined2 *)0x8c52 = 1;
          }
          else {
            *(int *)0x8c52 = *(int *)0x8c52 + 1;
          }
          cVar2 = FUN_1110_1400();
          if (cVar2 != '\0') {
            GETMESSAGETIME();
            FUN_1110_1850();
            FUN_1110_1bc3();
            FUN_1110_0b79();
            FUN_1098_1192();
            FUN_1058_00e8();
            FUN_1110_0be0();
            FUN_1110_143b();
          }
        }
        else {
          SENDMESSAGE();
          *(undefined2 *)0x3422 = 0;
        }
        local_37 = false;
        goto LAB_1110_132a;
      }
      if (param_3 == 0x30f) {
        FUN_1098_0f54();
        FUN_1098_05cf();
        goto LAB_1110_132a;
      }
    }
    else {
      if (param_3 == 0x3bc) {
        uVar5 = FUN_10e0_1157();
        local_37 = false;
        goto LAB_1110_132a;
      }
      if (param_3 == 0x3bd) {
        uVar5 = FUN_10e0_0f9b();
        local_37 = false;
        goto LAB_1110_132a;
      }
    }
    goto switchD_1110_0ca0_caseD_4;
  }
  if (param_3 != 0x115) {
    if (param_3 < 0x116) {
      if (param_3 == 0x111) {
        if (iVar3 == 0) {
          if (iVar6 == 0) {
            FUN_10a8_0885();
            local_37 = false;
          }
          else if (iVar6 == 1) {
            FUN_10a8_0885();
            local_37 = false;
          }
        }
        else if (iVar6 == 9) {
          FUN_1080_106e();
        }
        else if (iVar6 == 7) {
          *(int *)0x3422 = iVar3;
        }
        else if (iVar6 == 8) {
          *(undefined2 *)0x3422 = 0;
          SETFOCUS();
        }
        goto LAB_1110_132a;
      }
      if (param_3 == 0x114) goto LAB_1110_1260;
    }
    else {
      if (param_3 == 0x116) {
        iVar3 = GETMENU();
        if (iVar3 != 0) {
          FUN_10a8_0855();
        }
        goto LAB_1110_132a;
      }
      if (param_3 == 0x201) goto LAB_1110_103e;
    }
    goto switchD_1110_0ca0_caseD_4;
  }
LAB_1110_1260:
  GETWINDOWWORD();
  switch(param_2) {
  case 0:
    break;
  case 1:
    break;
  case 2:
    break;
  case 3:
    break;
  case 4:
    break;
  default:
    goto switchD_1110_127d_caseD_5;
  case 6:
    break;
  case 7:
  }
  FUN_1080_1b62();
switchD_1110_127d_caseD_5:
LAB_1110_132a:
  FUN_1038_0105();
  if (local_37) {
    uVar5 = DEFWINDOWPROC();
  }
  return uVar5;
}


