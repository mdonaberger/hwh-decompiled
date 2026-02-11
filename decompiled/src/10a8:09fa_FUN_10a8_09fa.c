/* Function: FUN_10a8_09fa at 10a8:09fa */

undefined2 __cdecl16far FUN_10a8_09fa(undefined2 param_1,int param_2)

{
  int unaff_BP;
  undefined2 uVar1;
  char *pcVar2;
  undefined2 unaff_SS;
  int in_stack_0000fff2;
  
  pcVar2 = (char *)0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = 0;
  if (param_2 == 300) {
    pcVar2 = (char *)s_AppEventMessage_1150_11da + 6;
    in_stack_0000fff2 = GETMENUITEMCOUNT(0x1000,param_1);
    in_stack_0000fff2 = in_stack_0000fff2 + -1;
LAB_10a8_0a48:
    uVar1 = GETSUBMENU(pcVar2,in_stack_0000fff2);
  }
  else {
    if (param_2 < 0x12d) {
      if ((param_2 == 0x81) || (param_2 == 0x82)) goto LAB_10a8_0a48;
    }
    else if (param_2 == 0x12d) {
      if (*(int *)0x3232 == 0) {
        return 0;
      }
      uVar1 = GETSUBMENU(0x1000,*(int *)0x3232 + -0xc6);
      return uVar1;
    }
    if ((199 < param_2) && (param_2 <= *(int *)0x1924)) {
      uVar1 = GETSUBMENU(0x1000,param_2 + -0xc6);
    }
  }
  return uVar1;
}


