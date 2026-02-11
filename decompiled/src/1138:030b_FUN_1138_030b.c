/* Function: FUN_1138_030b at 1138:030b */

undefined2 __cdecl16far FUN_1138_030b(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  
  if ((int)param_1 == 0 && param_1._2_2_ == 0) {
    uVar2 = 0;
  }
  else {
    iVar1 = ((int *)((int)param_1 + param_2))[1];
    iVar3 = *(int *)((int)param_1 + param_2);
    iVar3 = iVar3 - *(int *)(iVar3 + -2);
    uVar2 = *(undefined2 *)(*(int *)(iVar3 + -8) + 0x1a);
  }
  return uVar2;
}


