/* Function: FUN_1020_128c at 1020:128c */

void __cdecl16far FUN_1020_128c(undefined2 param_1,undefined2 param_2,long param_3)

{
  char cVar1;
  int iVar2;
  undefined2 unaff_SS;
  
  FUN_1000_41cb();
  for (iVar2 = 0; iVar2 < *(int *)0x5656; iVar2 = iVar2 + 1) {
    FUN_1000_480f(iVar2 * 0x10 + 0x5660);
    if (param_3 == 0) {
      cVar1 = '\x01';
    }
    else {
      cVar1 = FUN_1118_0de0(&stack0xfff4);
    }
    if (cVar1 != '\0') {
      FUN_10f0_1651(*(undefined2 *)(iVar2 * 0x10 + 0x5658),*(undefined2 *)(iVar2 * 0x10 + 0x565a),
                    *(undefined4 *)(iVar2 * 0x10 + 0x565c),param_1);
    }
  }
  return;
}


