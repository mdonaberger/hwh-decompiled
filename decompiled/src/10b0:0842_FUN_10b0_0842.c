/* Function: FUN_10b0_0842 at 10b0:0842 */

void __cdecl16far FUN_10b0_0842(int *param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*param_1 == 3) {
    FUN_10e0_0cc1();
    FUN_10b0_07b5(0);
    FUN_10e0_0cc1();
    FUN_10b0_080e();
    FUN_10e0_0cc1();
  }
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined4 *)0x193c = *(undefined4 *)((int *)param_1 + 1);
  iVar1 = *(int *)0x193c;
  *(undefined2 *)0x193a = *(undefined2 *)0x193e;
  *(int *)0x1938 = iVar1 + 0x22;
  FUN_10b0_00df(((int *)param_1)[3]);
  FUN_10b0_01ad();
  return;
}


