/* Function: FUN_10f0_438f at 10f0:438f */

void __cdecl16far FUN_10f0_438f(undefined4 param_1,int param_2,int param_3,long *param_4)

{
  long *plVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  plVar1 = (long *)param_4;
  plVar1[1] = (long)param_2;
  *param_4 = (long)param_3;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  plVar1[3] = plVar1[1] + *(long *)(iVar2 + 0x10);
  plVar1[2] = *param_4 + *(long *)(iVar2 + 0xc);
  if (*(int *)(iVar2 + 0x1a) != 0) {
    FUN_10f0_4116(plVar1,uVar3,-*(long *)(iVar2 + 0x20),-*(long *)(iVar2 + 0x1c));
  }
  return;
}


