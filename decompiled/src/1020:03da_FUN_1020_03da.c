/* Function: FUN_1020_03da at 1020:03da */

undefined2 __cdecl16far FUN_1020_03da(int *param_1,int *param_2)

{
  int *piVar1;
  int *piVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  piVar1 = (int *)param_1;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  piVar2 = (int *)param_2;
  if ((((piVar1[1] < piVar2[1]) || (piVar2[3] < piVar1[3])) || (*param_1 < *param_2)) ||
     (piVar2[2] < piVar1[2])) {
    uVar3 = 0;
  }
  else {
    uVar3 = 1;
  }
  return uVar3;
}


