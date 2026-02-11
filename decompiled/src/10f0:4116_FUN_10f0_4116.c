/* Function: FUN_10f0_4116 at 10f0:4116 */

void __cdecl16far FUN_10f0_4116(long *param_1,long param_2,long param_3)

{
  long *plVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  plVar1 = (long *)param_1;
  plVar1[1] = plVar1[1] + param_2;
  plVar1[3] = plVar1[3] + param_2;
  *param_1 = *param_1 + param_3;
  plVar1[2] = plVar1[2] + param_3;
  return;
}


