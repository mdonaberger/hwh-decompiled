/* Function: FUN_1000_0106 at 1000:0106 */

void FUN_1000_0106(void)

{
  code *pcVar1;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  FUN_1000_4a0c();
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  return;
}


