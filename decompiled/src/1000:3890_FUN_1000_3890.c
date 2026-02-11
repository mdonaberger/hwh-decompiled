/* Function: FUN_1000_3890 at 1000:3890 */

undefined2 __cdecl16far FUN_1000_3890(undefined2 param_1,int param_2)

{
  code *pcVar1;
  undefined2 uVar2;
  bool bVar3;
  undefined4 uVar4;
  
  switch(param_2) {
  case 0:
  case 6:
  case 7:
  case 8:
  case 9:
  case 10:
  case 0xe:
  case 0xf:
    bVar3 = false;
    break;
  default:
    bVar3 = true;
  }
  if (((!bVar3) || (DAT_1150_0032 == 0)) || (bVar3 = (bool)verr(), bVar3)) {
    pcVar1 = (code *)swi(0x21);
    uVar4 = (*pcVar1)();
    uVar2 = (undefined2)uVar4;
    if (param_2 == 0) {
      uVar2 = (int)((ulong)uVar4 >> 0x10);
    }
  }
  else {
    uVar2 = FUN_1000_1e9a(0x13);
  }
  return uVar2;
}


