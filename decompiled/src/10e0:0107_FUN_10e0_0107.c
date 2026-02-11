/* Function: FUN_10e0_0107 at 10e0:0107 */

void __cdecl16far FUN_10e0_0107(void)

{
  char cVar1;
  uint uVar2;
  int unaff_BP;
  uint uVar3;
  uint uVar4;
  undefined2 unaff_SS;
  uint uVar5;
  int iVar6;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  for (iVar6 = 0; iVar6 < 0x800; iVar6 = iVar6 + 1) {
    uVar5 = *(uint *)(iVar6 * 2 + 0x7834);
    if (uVar5 != 0) {
      uVar3 = 0;
      for (uVar4 = 1; uVar4 != 0; uVar4 = uVar4 * 2) {
        if ((uVar5 & uVar4) != 0) {
          uVar2 = iVar6 << 4 | uVar3;
          cVar1 = FUN_10e0_17f4(uVar2);
          if (cVar1 == '\0') {
            FUN_10e0_0053(uVar2);
          }
        }
        uVar3 = uVar3 + 1;
      }
      *(undefined2 *)(iVar6 * 2 + 0x7834) = 0;
    }
  }
  return;
}


