/* Function: FUN_1098_2a02 at 1098:2a02 */

void __cdecl16far FUN_1098_2a02(uint *param_1)

{
  uint uVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  uint uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_1098_292c((uint *)param_1,param_1._2_2_);
  if (*(int *)((int)*(undefined4 *)0x1498 + 2) != 0) {
    if ((*(byte *)((int)(uint *)param_1 + 0x19) & 1) == 0) {
      if ((((uint *)param_1)[0xc] & 0x10) == 0) {
        SETBKMODE(0x1000,2);
        SETBKCOLOR((char *)s_AppEventMessage_1150_11da + 6,
                   ((uint *)param_1)[3] >> 8 | ((uint *)param_1)[4] & 0xff00,
                   ((uint *)param_1)[5] >> 8 | 0x200);
      }
      else {
        SETBKMODE(0x1000,1);
      }
      uVar1 = *param_1 >> 8 | ((uint *)param_1)[1] & 0xff00;
      uVar2 = ((uint *)param_1)[2] >> 8 | 0x200;
    }
    else {
      SETBKMODE(0x1000,2);
      SETBKCOLOR((char *)s_AppEventMessage_1150_11da + 6,0,0);
      uVar1 = 0xffff;
      uVar2 = 0xff;
    }
    SETTEXTCOLOR((char *)s_AppEventMessage_1150_11da + 6,uVar1,uVar2);
  }
  return;
}


