/* Function: FUN_1000_43f5 at 1000:43f5 */

void __cdecl16near FUN_1000_43f5(void)

{
  uint in_AX;
  int iVar1;
  int *piVar2;
  int *piVar3;
  uint uVar4;
  uint unaff_DI;
  undefined2 unaff_ES;
  
  piVar3 = (int *)*(undefined2 *)(unaff_DI + 10);
  piVar2 = (int *)(unaff_DI + 10);
  do {
    while( true ) {
      iVar1 = *piVar3;
      uVar4 = iVar1 - 1;
      if (in_AX <= uVar4) {
        *(int *)(unaff_DI + 0xc) = *(int *)(unaff_DI + 0xc) - in_AX;
        iVar1 = (*piVar3 + -1) - in_AX;
        if (iVar1 != 0) {
          *(uint *)((int)piVar3 + iVar1) = in_AX;
          ((uint *)((int)piVar3 + iVar1))[1] = unaff_DI;
          *piVar3 = iVar1 + 1;
          return;
        }
        *piVar3 = *piVar3 + -1;
        iVar1 = piVar3[1];
        piVar3[1] = unaff_DI;
        *piVar2 = iVar1;
        return;
      }
      uVar4 = *(uint *)((int)piVar3 + uVar4);
      if ((uVar4 & 1) == 0) break;
      *piVar3 = *piVar3 + (uVar4 - 1);
      piVar3[1] = *(int *)((int)piVar3 + iVar1 + 1);
    }
    piVar2 = piVar3 + 1;
    piVar3 = (int *)piVar3[1];
  } while (piVar3 != (int *)0x0);
  return;
}


