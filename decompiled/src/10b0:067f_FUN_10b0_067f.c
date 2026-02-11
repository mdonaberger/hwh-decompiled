/* Function: FUN_10b0_067f at 10b0:067f */

void __cdecl16far FUN_10b0_067f(long param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 != 0) {
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    iVar1 = (int)param_1;
    if (*(int *)(iVar1 + 0x20) != 0) {
      FUN_10b0_05bd(iVar1,uVar2);
      FREELIBRARY(0x1000,*(undefined2 *)(iVar1 + 0x20));
    }
    FUN_1120_0833(iVar1,uVar2);
  }
  return;
}


