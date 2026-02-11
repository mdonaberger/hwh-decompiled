/* Function: FUN_10f8_0553 at 10f8:0553 */

void __cdecl16far FUN_10f8_0553(int *param_1)

{
  int iVar1;
  undefined1 local_604 [1522];
  undefined2 uStack_12;
  undefined2 uStack_10;
  undefined1 *puStack_e;
  
  FUN_1000_41cb();
  for (iVar1 = 0; iVar1 < 0x100; iVar1 = iVar1 + 1) {
    puStack_e = (undefined1 *)(*param_1 + iVar1 * 8 + 10);
    uStack_10 = 0x1000;
    uStack_12 = 0x594;
    FUN_1000_480f();
  }
  for (iVar1 = 0; iVar1 < 0x100; iVar1 = iVar1 + 1) {
    puStack_e = local_604 + iVar1 * 6;
    uStack_10 = 0x1000;
    uStack_12 = 0x5d5;
    FUN_1000_480f();
  }
  return;
}


