/* Function: FUN_1000_359e at 1000:359e */

undefined2 __cdecl16far FUN_1000_359e(int param_1)

{
  code *pcVar1;
  undefined2 uVar2;
  int unaff_BP;
  int iVar3;
  undefined1 in_CF;
  
  iVar3 = unaff_BP + 1;
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)();
  if ((bool)in_CF) {
    uVar2 = FUN_1000_1e9a(uVar2,iVar3);
  }
  else {
    *(undefined2 *)(param_1 * 2 + 0x45ac) = 0;
    uVar2 = 0;
  }
  return uVar2;
}


