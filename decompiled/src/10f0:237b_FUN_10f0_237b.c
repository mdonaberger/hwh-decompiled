/* Function: FUN_10f0_237b at 10f0:237b */

void __cdecl16far FUN_10f0_237b(undefined4 param_1,long *param_2)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int iVar2;
  int unaff_BP;
  long lVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_1020_0000();
  lVar3 = CONCAT22(in_DX,uVar1);
  iVar2 = (int)param_1;
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 == (long *)0x0) {
    *(undefined4 *)(iVar2 + 0x34) = 0;
    *(undefined4 *)(iVar2 + 0x30) = 0;
    if ((*(long *)(iVar2 + 0x2c) != lVar3) || (*(long *)(iVar2 + 0x38) < *(long *)(iVar2 + 0xc))) {
      *(undefined4 *)(iVar2 + 0x38) = *(undefined4 *)(iVar2 + 0xc);
    }
    *(undefined4 *)(iVar2 + 0x3c) = *(undefined4 *)(iVar2 + 0x10);
  }
  else if (*(long *)(iVar2 + 0x2c) == lVar3) {
    if (*param_2 < *(long *)(iVar2 + 0x30)) {
      *(long *)(iVar2 + 0x30) = *param_2;
    }
    if (((long *)param_2)[1] < *(long *)(iVar2 + 0x34)) {
      *(long *)(iVar2 + 0x34) = ((long *)param_2)[1];
    }
    if (*(long *)(iVar2 + 0x3c) < ((long *)param_2)[3]) {
      *(long *)(iVar2 + 0x3c) = ((long *)param_2)[3];
    }
    if (*(long *)(iVar2 + 0x38) < ((long *)param_2)[2]) {
      *(long *)(iVar2 + 0x38) = ((long *)param_2)[2];
    }
  }
  else {
    lVar3 = CONCAT22(uVar1,iVar2 + 0x30);
    FUN_1000_480f((long *)param_2,param_2._2_2_,iVar2 + 0x30,uVar1);
  }
  *(long *)(iVar2 + 0x2c) = lVar3;
  return;
}


