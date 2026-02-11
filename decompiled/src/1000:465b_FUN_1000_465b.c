/* Function: FUN_1000_465b at 1000:465b */

int __cdecl16far FUN_1000_465b(void)

{
  undefined2 uVar1;
  int unaff_DI;
  int unaff_ES;
  long lVar2;
  uint in_stack_0000000c;
  
  lVar2 = FUN_1000_3a42();
  uVar1 = DAT_1150_0045;
  if (lVar2 == 0) {
    unaff_DI = 0;
  }
  else {
    DAT_1150_0045 = in_stack_0000000c | 0x40;
    FUN_1000_4263();
    if ((((int)((ulong)lVar2 >> 0x10) == 0) && ((int)lVar2 != -1)) &&
       (unaff_DI != 0 || unaff_ES != 0)) {
      FUN_1000_1258();
    }
  }
  DAT_1150_0045 = uVar1;
  return unaff_DI;
}


