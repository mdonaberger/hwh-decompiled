/* Function: FUN_10a0_14ec at 10a0:14ec */

int __cdecl16far FUN_10a0_14ec(void)

{
  undefined2 *puVar1;
  int iVar2;
  int in_DX;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 local_26;
  int iVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_1138_0000();
  uVar3 = 0x1000;
  iVar2 = FUN_1000_415e(0x13);
  iVar4 = in_DX;
  if (iVar2 != 0 || in_DX != 0) {
    uVar3 = 0x1048;
    FUN_1048_0000(in_DX);
    iVar2 = in_DX;
  }
  *(int *)0x6c66 = iVar4;
  *(int *)0x6c64 = iVar2;
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)0x6c64 + 4);
  (*(code *)*puVar1)(uVar3,*(undefined2 *)0x6c64,*(undefined2 *)0x6c66,
                     (char *)s_Memory_error__1150_1416 + 6,0x10c8);
  iVar2 = FUN_1080_0a15(0x15ac);
  *(undefined2 *)0x6c62 = unaff_SS;
  *(undefined2 *)0x6c60 = 0x15ac;
  if (iVar2 != -1) {
    iVar2 = FUN_1080_0a79((char *)s_engine_rf_1150_1572);
    *(undefined2 *)0x6c62 = unaff_SS;
    *(undefined2 *)0x6c60 = (char *)s_engine_rf_1150_157c;
  }
  *(undefined2 *)0x14 = local_26;
  return iVar2;
}


