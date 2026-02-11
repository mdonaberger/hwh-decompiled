/* Function: FUN_10d0_0b79 at 10d0:0b79 */

void __cdecl16far FUN_10d0_0b79(undefined4 param_1,undefined2 param_2,int param_3)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  int *piVar3;
  char cVar4;
  int iVar5;
  int unaff_BP;
  undefined2 uVar6;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  if (*(int *)(iVar5 + 0x10) == param_3) {
    cVar4 = FUN_10d0_0a4e(iVar5,uVar6,1);
    if (cVar4 != '\0') {
      uVar1 = *(undefined2 *)(iVar5 + 0xe);
      puVar2 = (undefined2 *)*(undefined2 *)(iVar5 + 0xc);
      *(int *)(iVar5 + 0xc) = *(int *)(iVar5 + 0xc) + 2;
      *puVar2 = param_2;
      FUN_10d0_08d2(iVar5,uVar6,param_2);
    }
  }
  else {
    cVar4 = FUN_10d0_0a4e(iVar5,uVar6,3);
    if (cVar4 != '\0') {
      if (*(int *)(iVar5 + 0x10) != 0x7fff) {
        uVar1 = *(undefined2 *)(iVar5 + 0xe);
        puVar2 = (undefined2 *)*(undefined2 *)(iVar5 + 0xc);
        *(int *)(iVar5 + 0xc) = *(int *)(iVar5 + 0xc) + 2;
        *puVar2 = 0x7fff;
      }
      uVar1 = *(undefined2 *)(iVar5 + 0xe);
      piVar3 = (int *)*(undefined2 *)(iVar5 + 0xc);
      *(int *)(iVar5 + 0xc) = *(int *)(iVar5 + 0xc) + 2;
      *piVar3 = param_3;
      uVar1 = *(undefined2 *)(iVar5 + 0xe);
      puVar2 = (undefined2 *)*(undefined2 *)(iVar5 + 0xc);
      *(int *)(iVar5 + 0xc) = *(int *)(iVar5 + 0xc) + 2;
      *puVar2 = param_2;
      FUN_10d0_0843(iVar5,uVar6,param_2,param_3);
    }
    *(int *)(iVar5 + 0x10) = param_3;
  }
  return;
}


