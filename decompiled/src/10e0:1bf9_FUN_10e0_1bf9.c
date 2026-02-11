/* Function: FUN_10e0_1bf9 at 10e0:1bf9 */

int __cdecl16far FUN_10e0_1bf9(undefined4 param_1,long param_2)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 unaff_SS;
  int iVar4;
  long lVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(byte *)(iVar1 + 0x38) & 0x20) == 0) {
    iVar4 = (int)*(undefined4 *)(iVar1 + 0x10) + (int)*(undefined4 *)(iVar1 + 0x14);
  }
  else {
    if (*(long *)0x203c == 0) {
      uVar2 = FUN_10a8_054e(0x4000);
      *(undefined2 *)0x203e = in_DX;
      *(undefined2 *)0x203c = uVar2;
      if (*(long *)0x203c == 0) {
        FUN_1050_19ba();
      }
    }
    lVar5 = param_2;
    FUN_10a0_1c3d(*(undefined2 *)(iVar1 + 0xc),*(undefined2 *)(iVar1 + 0xe),
                  *(long *)(iVar1 + 0x14) + *(long *)(iVar1 + 0x18),(int)param_2,
                  (int)((ulong)param_2 >> 0x10));
    iVar4 = (int)lVar5;
    if (8 < *(int *)(iVar1 + 0x30)) {
      param_2 = param_2 / 2;
      FUN_10c8_0000(param_2);
      iVar4 = (int)param_2;
    }
  }
  return iVar4;
}


