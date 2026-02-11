/* Function: FUN_1000_1ce6 at 1000:1ce6 */

void __cdecl16far FUN_1000_1ce6(undefined2 param_1,uint *param_2)

{
  code *pcVar1;
  byte bVar2;
  
  pcVar1 = (code *)swi(0x21);
  bVar2 = (*pcVar1)();
  *param_2 = (uint)bVar2;
  return;
}


