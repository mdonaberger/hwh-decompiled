/* Function: FUN_10f0_2cdb at 10f0:2cdb */

void __cdecl16far FUN_10f0_2cdb(undefined4 *param_1,undefined4 param_2)

{
  char cVar1;
  int iVar2;
  undefined4 *puVar3;
  int unaff_BP;
  undefined2 uVar4;
  undefined2 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  *param_1 = param_2;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  *(undefined1 *)((int)puVar3 + 6) = *(undefined1 *)(iVar2 + 0x52);
  *(undefined1 *)(iVar2 + 0x52) = 1;
  if (*(long *)(iVar2 + 0x40) == 0) {
    *(undefined2 *)(puVar3 + 1) = 0x100;
  }
  else {
    cVar1 = FUN_1120_1010(*(undefined2 *)(iVar2 + 0x40),*(undefined2 *)(iVar2 + 0x42));
    *(int *)(puVar3 + 1) = (int)cVar1;
    FUN_1120_0fd1(*(undefined2 *)(iVar2 + 0x40),*(undefined2 *)(iVar2 + 0x42));
  }
  return;
}


