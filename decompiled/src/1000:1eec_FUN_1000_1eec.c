/* Function: FUN_1000_1eec at 1000:1eec */

uint __cdecl16far FUN_1000_1eec(void)

{
  code *pcVar1;
  uint extraout_DX;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  return extraout_DX & 0x80;
}


