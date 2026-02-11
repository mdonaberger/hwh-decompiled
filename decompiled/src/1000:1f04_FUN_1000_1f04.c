/* Function: FUN_1000_1f04 at 1000:1f04 */

void __cdecl16far FUN_1000_1f04(int param_1)

{
  uint *puVar1;
  code *pcVar2;
  undefined2 uVar3;
  int unaff_BP;
  int iVar4;
  bool bVar5;
  
  iVar4 = unaff_BP + 1;
  puVar1 = (uint *)(param_1 * 2 + 0x45ac);
  bVar5 = false;
  *puVar1 = *puVar1 & 0xfdff;
  pcVar2 = (code *)swi(0x21);
  uVar3 = (*pcVar2)();
  if (bVar5) {
    FUN_1000_1e9a(uVar3,iVar4);
  }
  return;
}


