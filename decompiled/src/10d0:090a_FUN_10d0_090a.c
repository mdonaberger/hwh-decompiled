/* Function: FUN_10d0_090a at 10d0:090a */

void __cdecl16far FUN_10d0_090a(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)(iVar2 + 8);
  *(undefined2 *)(iVar2 + 0xe) = *(undefined2 *)(iVar2 + 10);
  *(int *)(iVar2 + 0xc) = iVar1 + 10;
  *(undefined2 *)(iVar2 + 0x10) = 0x7fff;
  FUN_10d0_0806(iVar2,uVar3);
  return;
}


