/* Function: FUN_1000_1cce at 1000:1cce */

void __cdecl16far FUN_1000_1cce(int *param_1)

{
  code *pcVar1;
  byte bVar2;
  
  pcVar1 = (code *)swi(0x21);
  bVar2 = (*pcVar1)();
  *param_1 = bVar2 + 1;
  return;
}


