/* Function: FUN_1000_35d6 at 1000:35d6 */

void FUN_1000_35d6(void)

{
  code *pcVar1;
  undefined2 uVar2;
  undefined1 in_CF;
  
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)();
  if ((bool)in_CF) {
    FUN_1000_1e9a(uVar2);
  }
  return;
}


