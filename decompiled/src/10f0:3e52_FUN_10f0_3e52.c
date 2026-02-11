/* Function: FUN_10f0_3e52 at 10f0:3e52 */

void __cdecl16far FUN_10f0_3e52(undefined4 param_1,int param_2,int param_3,int *param_4)

{
  int iVar1;
  int *piVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  piVar2 = (int *)param_4;
  piVar2[1] = *(int *)(iVar1 + 0x16) + param_3;
  *param_4 = *(int *)(iVar1 + 0x14) + param_2;
  if (*(int *)(iVar1 + 0x1a) == 0) {
    piVar2[3] = piVar2[1] + *(int *)(iVar1 + 0x10);
    iVar1 = *(int *)(iVar1 + 0xc);
  }
  else {
    piVar2[3] = piVar2[1] + *(int *)(iVar1 + 0x1a);
    iVar1 = *(int *)(iVar1 + 0x18);
  }
  piVar2[2] = iVar1 + *param_4;
  return;
}


