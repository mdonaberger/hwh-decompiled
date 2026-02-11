/* Function: FUN_1000_379a at 1000:379a */

int __cdecl16far FUN_1000_379a(undefined2 param_1,undefined2 param_2,uint param_3)

{
  code *pcVar1;
  int iVar2;
  undefined2 unaff_SI;
  bool bVar3;
  
  bVar3 = false;
  pcVar1 = (code *)swi(0x21);
  iVar2 = (*pcVar1)();
  if (bVar3) {
    iVar2 = FUN_1000_1e9a(iVar2);
  }
  else {
    *(uint *)(iVar2 * 2 + 0x45ac) = param_3 & 0xb8ff | 0x8000;
  }
  return iVar2;
}


