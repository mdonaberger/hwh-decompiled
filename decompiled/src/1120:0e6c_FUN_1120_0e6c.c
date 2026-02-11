/* Function: FUN_1120_0e6c at 1120:0e6c */

void __cdecl16far FUN_1120_0e6c(undefined4 *param_1,undefined4 param_2)

{
  char cVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  *(undefined4 *)0x3bec = param_1;
  cVar1 = FUN_1120_0752((undefined4 *)param_1,param_1._2_2_);
  if (cVar1 != '\0') {
    uVar2 = FUN_1120_0951(*(undefined2 *)param_1,*(undefined2 *)((int)(undefined4 *)param_1 + 2),
                          param_2);
    if (*(int *)0x3be6 == 0) {
      *param_1 = CONCAT22(in_DX,uVar2);
      ((undefined4 *)param_1)[1] = param_2;
    }
  }
  *(undefined4 *)0x3bec = 0;
  return;
}


