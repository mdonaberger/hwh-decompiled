/* Function: FUN_1020_21e9 at 1020:21e9 */

void __cdecl16far FUN_1020_21e9(long *param_1,long *param_2)

{
  long lVar1;
  long *plVar2;
  int iVar3;
  int unaff_BP;
  undefined2 uVar4;
  undefined2 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  plVar2 = (long *)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if ((long *)*param_2 == param_1) {
    lVar1 = plVar2[1];
    uVar5 = (undefined2)((ulong)*param_1 >> 0x10);
    iVar3 = (int)*param_1;
    *(undefined2 *)(iVar3 + 6) = *(undefined2 *)((int)plVar2 + 6);
    *(undefined2 *)(iVar3 + 4) = (int)lVar1;
    *(long *)plVar2[1] = *param_1;
    *param_2 = *param_1;
  }
  else {
    lVar1 = plVar2[1];
    uVar5 = (undefined2)((ulong)*param_1 >> 0x10);
    iVar3 = (int)*param_1;
    *(undefined2 *)(iVar3 + 6) = *(undefined2 *)((int)plVar2 + 6);
    *(undefined2 *)(iVar3 + 4) = (int)lVar1;
    *(long *)plVar2[1] = *param_1;
  }
  return;
}


