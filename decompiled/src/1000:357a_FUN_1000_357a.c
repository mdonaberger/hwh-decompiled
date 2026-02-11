/* Function: FUN_1000_357a at 1000:357a */

undefined2 __cdecl16far FUN_1000_357a(void)

{
  code *pcVar1;
  undefined2 uVar2;
  int unaff_BP;
  int iVar3;
  undefined1 in_CF;
  undefined2 in_stack_0000000a;
  
  iVar3 = unaff_BP + 1;
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)();
  if ((bool)in_CF) {
    in_stack_0000000a = FUN_1000_1e9a(uVar2,iVar3);
  }
  return in_stack_0000000a;
}


