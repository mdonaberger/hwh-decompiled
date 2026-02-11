/* Function: FUN_10f0_26b7 at 10f0:26b7 */

void __cdecl16far FUN_10f0_26b7(void)

{
  uint uVar1;
  undefined2 *puVar2;
  int iVar3;
  int unaff_BP;
  int iVar4;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  for (iVar4 = 0; iVar4 < 30999; iVar4 = iVar4 + 1) {
    iVar3 = iVar4 >> 0xf;
    uVar1 = FUN_1000_3a24();
    puVar2 = (undefined2 *)(uVar1 + *(uint *)0x884a);
    iVar3 = (iVar3 + (uint)CARRY2(uVar1,*(uint *)0x884a)) * 0x100 + *(int *)0x884c;
    puVar2[1] = 0;
    *puVar2 = 0;
  }
  return;
}


