/* Function: FUN_1000_35f5 at 1000:35f5 */

void FUN_1000_35f5(void)

{
  code *pcVar1;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  return;
}


