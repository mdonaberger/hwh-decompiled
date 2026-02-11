/* Function: FUN_1128_1551 at 1128:1551 */

void __cdecl16far FUN_1128_1551(undefined4 param_1,long param_2)

{
  char *pcVar1;
  int iVar2;
  char *pcVar3;
  char *pcVar4;
  char *pcVar5;
  undefined2 unaff_SS;
  char *pcVar6;
  char *pcVar7;
  char *pcVar8;
  char *local_12;
  int local_10;
  char *local_e;
  int local_c;
  char *local_a;
  
  FUN_1000_41cb();
  pcVar1 = (char *)*(int *)((int)param_1 + 5);
  local_a = (char *)0xf;
  local_c = 0x1000;
  local_e = (char *)s_engine_rf_1150_1572 + 4;
  local_e = (char *)GETSYSTEMMETRICS();
  local_10 = 6;
  local_12 = (char *)s_AppEventMessage_1150_11da + 6;
  iVar2 = GETSYSTEMMETRICS();
  pcVar5 = local_12 + iVar2;
  local_12 = pcVar1;
  pcVar3 = (char *)GETMENU((char *)s_AppEventMessage_1150_11da + 6);
  if (param_2 == 0) {
    pcVar4 = (char *)0x0;
  }
  else {
    pcVar4 = (char *)LOADMENU((char *)s_AppEventMessage_1150_11da + 6,(char *)s_MenuBar_1150_3c3b,
                              unaff_SS);
  }
  if (pcVar4 != pcVar3) {
    pcVar6 = (char *)s_AppEventMessage_1150_11da + 6;
    pcVar7 = pcVar4;
    pcVar8 = pcVar1;
    SETMENU((char *)s_AppEventMessage_1150_11da + 6,pcVar4);
    if ((pcVar4 == (char *)0x0) || (local_a = pcVar5, pcVar3 != (char *)0x0)) {
      if ((pcVar4 == (char *)0x0) && (pcVar3 != (char *)0x0)) {
        local_a = (char *)-(int)pcVar5;
      }
      else {
        local_a = (char *)0x0;
      }
    }
    if (local_a != (char *)0x0) {
      pcVar7 = pcVar1;
      GETWINDOWRECT((char *)s_AppEventMessage_1150_11da + 6,&local_12,unaff_SS);
      pcVar8 = local_a + (local_c - local_10);
      pcVar6 = pcVar1;
      SETWINDOWPOS((char *)s_AppEventMessage_1150_11da + 6,0x16,pcVar8,(int)local_e - (int)local_12,
                   0,0,0);
    }
    if (pcVar4 != (char *)0x0) {
      FUN_10a8_0c53(pcVar4);
      DRAWMENUBAR(0x10a8,pcVar1,pcVar6,pcVar7,pcVar8);
    }
    if (pcVar3 != (char *)0x0) {
      DESTROYMENU((char *)s_AppEventMessage_1150_11da + 6,pcVar3);
    }
  }
  return;
}


