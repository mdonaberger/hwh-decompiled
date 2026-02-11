/* Function: FUN_1110_08e3 at 1110:08e3 */

void __cdecl16far FUN_1110_08e3(undefined4 param_1)

{
  char cVar1;
  int iVar2;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(int *)0x3306 == 0) {
    if (*(int *)((int)param_1 + 2) == 0x12) {
      *(undefined1 *)0x341e = 1;
    }
    else {
      cVar1 = FUN_1028_00b9((int)param_1,param_1._2_2_);
      if ((cVar1 == '\0') && (cVar1 = FUN_1110_088a((int)param_1,param_1._2_2_), cVar1 == '\0')) {
        TRANSLATEMESSAGE(0x1028,(int)param_1);
        DISPATCHMESSAGE((char *)s_AppEventMessage_1150_11da + 6,(int)param_1);
      }
    }
  }
  else {
    iVar2 = ISDIALOGMESSAGE(0x1000,(int)param_1,param_1._2_2_);
    if (iVar2 == 0) {
      TRANSLATEMESSAGE((char *)s_AppEventMessage_1150_11da + 6,(int)param_1);
      DISPATCHMESSAGE((char *)s_AppEventMessage_1150_11da + 6,(int)param_1);
    }
  }
  return;
}


