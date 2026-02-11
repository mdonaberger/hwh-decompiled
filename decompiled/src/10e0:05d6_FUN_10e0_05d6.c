/* Function: FUN_10e0_05d6 at 10e0:05d6 */

void __cdecl16far FUN_10e0_05d6(int param_1)

{
  int iVar1;
  int unaff_BP;
  int iVar2;
  int iVar3;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 == 0) {
    for (iVar3 = 1; iVar3 < 5; iVar3 = iVar3 + 1) {
      for (iVar2 = 0; iVar2 < 6; iVar2 = iVar2 + 1) {
        *(undefined2 *)(iVar2 * 10 + iVar3 * 2 + 0x75b0) = 0;
        iVar1 = iVar2 * 0x14 + iVar3 * 4;
        *(undefined2 *)(iVar1 + 0x75ee) = 0;
        *(undefined2 *)(iVar1 + 0x75ec) = 0;
      }
    }
  }
  else {
    for (iVar3 = 0; iVar3 < 6; iVar3 = iVar3 + 1) {
      *(undefined2 *)(iVar3 * 10 + param_1 * 2 + 0x75b0) = 0;
      iVar2 = iVar3 * 0x14 + param_1 * 4;
      *(undefined2 *)(iVar2 + 0x75ee) = 0;
      *(undefined2 *)(iVar2 + 0x75ec) = 0;
    }
  }
  for (iVar3 = 0; iVar3 < 0x1e; iVar3 = iVar3 + 1) {
    if ((param_1 == 0) || (*(int *)(iVar3 * 8 + 0x774a) == param_1)) {
      *(undefined2 *)(iVar3 * 8 + 0x7746) = 0;
      *(undefined2 *)(iVar3 * 8 + 0x7744) = 0;
      *(undefined2 *)(iVar3 * 8 + 0x774a) = 0;
      *(undefined2 *)(iVar3 * 8 + 0x7748) = 0;
    }
  }
  return;
}


