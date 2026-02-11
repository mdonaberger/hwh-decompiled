/* Function: FUN_1138_0363 at 1138:0363 */

void __cdecl16far FUN_1138_0363(void)

{
  int iVar1;
  int *piVar2;
  int iVar3;
  int iVar4;
  char *pcVar5;
  int iVar6;
  undefined2 uVar7;
  char *unaff_SS;
  
  pcVar5 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  DAT_1150_4126 = unaff_SS;
  if (unaff_SS == (char *)s_AnimateIdle_____a_>things__1150_114b + 5) {
    DAT_1150_4128 = FUN_1000_1c22();
  }
  else {
    if (DAT_1150_4108 == 0 && DAT_1150_410a == (char *)0x0) {
      DAT_1150_4108 = FUN_1000_1827();
      DAT_1150_410a = pcVar5;
    }
    DAT_1150_4128 = FUN_1000_1b2b();
  }
  DAT_1150_412a = pcVar5;
  iVar3 = FUN_1000_1b2b();
  piVar2 = (int *)*(undefined4 *)(iVar3 + 8);
  iVar3 = ((int *)piVar2)[1];
  iVar1 = *piVar2;
  iVar6 = iVar3;
  iVar4 = FUN_1000_1b2b();
  uVar7 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)(iVar4 + 8) >> 0x10);
  iVar6 = (int)*(undefined4 *)*(undefined4 *)(iVar4 + 8);
  *(int *)(iVar6 + 0x22) = iVar3;
  *(int *)(iVar6 + 0x20) = iVar1 + 0xa8;
  DAT_1150_3fe2 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  DAT_1150_3fe0 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  return;
}


