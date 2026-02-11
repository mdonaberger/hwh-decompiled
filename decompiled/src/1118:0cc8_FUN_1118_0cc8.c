/* Function: FUN_1118_0cc8 at 1118:0cc8 */

void __cdecl16far FUN_1118_0cc8(int *param_1,int param_2,int param_3)

{
  int *piVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  piVar1 = (int *)param_1;
  piVar1[1] = piVar1[1] + param_2;
  piVar1[3] = piVar1[3] - param_2;
  *param_1 = *param_1 + param_3;
  piVar1[2] = piVar1[2] - param_3;
  return;
}


