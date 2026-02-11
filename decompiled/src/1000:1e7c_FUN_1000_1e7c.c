/* Function: FUN_1000_1e7c at 1000:1e7c */

undefined2 __cdecl16far FUN_1000_1e7c(void)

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
    uVar2 = 0;
  }
  return uVar2;
}


