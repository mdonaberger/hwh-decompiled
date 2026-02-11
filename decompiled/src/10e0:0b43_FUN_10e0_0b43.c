/* Function: FUN_10e0_0b43 at 10e0:0b43 */

void __cdecl16far FUN_10e0_0b43(void)

{
  char *pcVar1;
  int unaff_BP;
  int iVar2;
  int iVar3;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar3 = *(int *)0x7582;
  while (iVar2 = iVar3 + 1, iVar2 < 6) {
    pcVar1 = (char *)(iVar3 + 0x7725);
    iVar3 = iVar2;
    if ((*pcVar1 == 'P') && ((*(ulong *)(iVar2 * 0x20 + 0x7674) & 1) != 0)) {
      FUN_10e0_0ec3(iVar2);
    }
  }
  for (iVar3 = 0; iVar3 <= *(int *)0x7582; iVar3 = iVar3 + 1) {
    if ((*(char *)(iVar3 + 0x7724) == 'P') && ((*(ulong *)(iVar3 * 0x20 + 0x7674) & 1) != 0)) {
      FUN_10e0_0ec3(iVar3);
    }
  }
  return;
}


